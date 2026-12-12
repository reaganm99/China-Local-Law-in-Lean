import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第二十四条（节选）　城市管理执法主管部门应当在其网站和其他媒体上公开下列信息：（一）户外广告设置专项规划、技术规范；（二）大型户外广告设置行政许可的条件、程序、期限；（三）大型户外广告设置申请表标准文本；（四）其他应当公开的户外广告设置资料和信息；（五）招牌设置技术规范以及登记备案的材料、流程、监管、处罚等具体信息。
逐项履行核对
-/
def check_cc817380cd62_24 : Rule := ⟨.duty, "城市管理执法主管部门应当在其网站和其他媒体上公开下列信息：", ["户外广告设置专项规划、技术规范", "大型户外广告设置行政许可的条件、程序、期限", "大型户外广告设置申请表标准文本", "其他应当公开的户外广告设置资料和信息", "招牌设置技术规范以及登记备案的材料、流程、监管、处罚等具体信息"]⟩
theorem rule_cc817380cd62_24 (e : Evidence) (k : Nat) (s : String) (h : check_cc817380cd62_24.items[k]? = some s) :
    (review check_cc817380cd62_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cc817380cd62_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cc817380cd62_24 e k s h, applicable check_cc817380cd62_24 e k s h⟩
example : probes check_cc817380cd62_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第九条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）购物购票、等候服务和进出各类公共场所时依次排队，不加塞、不拥挤；（二）公共场所言行举止文明，不赤胸裸背、不大声喧哗；（三）参加或者观看文艺演出、体育赛事、节日庆典等，服从现场管理，遵守观赏礼仪，文明喝彩助威；（四）爱护公共设施，不擅自改变公共设施的用途，不躺卧公共座椅；（五）禁止从建（构）筑物中抛掷物品，不侵占公共场地、疏散通道、安全出口、消防通道，不侵占、损毁无障碍设施，不在车行道内兜售、发放物品；（六）在公共场所开展广场舞、敲锣鼓、拉二胡、吹唢呐、唱歌（戏）、打陀螺、甩鞭子等文体休闲活动，遵守该场所的管理规定或者行为公约，合理使用场地及设施，不产生环境噪声污染，不影响他人正常生活；（七）法律法规的其他规定。
逐项履行核对
-/
def check_5a029a726531_9 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列行为规范：", ["购物购票、等候服务和进出各类公共场所时依次排队，不加塞、不拥挤", "公共场所言行举止文明，不赤胸裸背、不大声喧哗", "参加或者观看文艺演出、体育赛事、节日庆典等，服从现场管理，遵守观赏礼仪，文明喝彩助威", "爱护公共设施，不擅自改变公共设施的用途，不躺卧公共座椅", "禁止从建（构）筑物中抛掷物品，不侵占公共场地、疏散通道、安全出口、消防通道，不侵占、损毁无障碍设施，不在车行道内兜售、发放物品", "在公共场所开展广场舞、敲锣鼓、拉二胡、吹唢呐、唱歌（戏）、打陀螺、甩鞭子等文体休闲活动，遵守该场所的管理规定或者行为公约，合理使用场地及设施，不产生环境噪声污染，不影响他人正常生活", "法律法规的其他规定"]⟩
theorem rule_5a029a726531_9 (e : Evidence) (k : Nat) (s : String) (h : check_5a029a726531_9.items[k]? = some s) :
    (review check_5a029a726531_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5a029a726531_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5a029a726531_9 e k s h, applicable check_5a029a726531_9 e k s h⟩
example : probes check_5a029a726531_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
