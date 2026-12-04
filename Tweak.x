#import <UIKit/UIKit.h>

@interface CSQuickActionsView : UIView
@property (nonatomic, retain) UIView *cameraButton;
@property (nonatomic, retain) UIView *flashlightButton;
@end

UIDynamicAnimator *animator = nil;
UIGravityBehavior *gravity = nil;
UICollisionBehavior *collision = nil;

%hook CSQuickActionsView
- (void)layoutSubviews {
    %orig;
    UIView *cameraBtn = [self valueForKey:@"_cameraButton"];
    UIView *flashlightBtn = [self valueForKey:@"_flashlightButton"];

    if (cameraBtn && flashlightBtn && !animator) {
        animator = [[UIDynamicAnimator alloc] initWithReferenceView:self];
        gravity = [[UIGravityBehavior alloc] initWithItems:@[cameraBtn, flashlightBtn]];
        gravity.gravityDirection = CGVectorMake(0.0, 1.0); 

        collision = [[UICollisionBehavior alloc] initWithItems:@[cameraBtn, flashlightBtn]];
        collision.translatesReferenceBoundsIntoBoundary = YES;

        UIDynamicItemBehavior *properties = [[UIDynamicItemBehavior alloc] initWithItems:@[cameraBtn, flashlightBtn]];
        properties.elasticity = 0.6;
        properties.density = 1.0;

        [animator addBehavior:gravity];
        [animator addBehavior:collision];
        [animator addBehavior:properties];
    }
}
%end
