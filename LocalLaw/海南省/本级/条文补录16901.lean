import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十三条（节选）　除下列活动外，海南热带雨林国家公园核心保护区内禁止人为活动：（一）为保护海南热带雨林国家公园开展的调查监测、生态修复、管护巡护等活动，包括开展上述活动中进行的必要拍摄；（二）科研观测、基础测绘、文物保护、防灾减灾、应急救援活动，包括科研机构、高等院校在科研观测活动中，不损害动植物个体生存的前提下开展的确有必要的采集植物相关结构、动物相关痕迹的活动；
按共同前提逐项核对前两项归属
-/
def check_498efbd5e64d_23 : Rule :=
  ⟨"除下列活动外，海南热带雨林国家公园核心保护区内禁止人为活动", .member, "为保护海南热带雨林国家公园开展的调查监测、生态修复、管护巡护等活动，包括开展上述活动中进行的必要拍摄", "科研观测、基础测绘、文物保护、防灾减灾、应急救援活动，包括科研机构、高等院校在科研观测活动中，不损害动植物个体生存的前提下开展的确有必要的采集植物相关结构、动物相关痕迹的活动"⟩
theorem rule_498efbd5e64d_23 (e : Evidence) (i : Position) :
    review check_498efbd5e64d_23 e i = .listed ↔
    e.applies check_498efbd5e64d_23 i (words check_498efbd5e64d_23 i) = .yes ∧
    e.fact check_498efbd5e64d_23 i (words check_498efbd5e64d_23 i) = .yes :=
  positive_iff check_498efbd5e64d_23 e i
example : tests check_498efbd5e64d_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第十七条（节选）　县级以上人民政府公安机关招聘下列岗位的辅警，可以简化招聘程序或者采取其他测评方法：（一）具备大型车辆、船舶驾驶等资质的；（二）具备排爆搜救、擒拿格斗、警犬训导等特殊技能的；
按共同前提逐项核对前两项归属
-/
def check_1f63e24732fc_17 : Rule :=
  ⟨"县级以上人民政府公安机关招聘下列岗位的辅警，可以简化招聘程序或者采取其他测评方法", .member, "具备大型车辆、船舶驾驶等资质的", "具备排爆搜救、擒拿格斗、警犬训导等特殊技能的"⟩
theorem rule_1f63e24732fc_17 (e : Evidence) (i : Position) :
    review check_1f63e24732fc_17 e i = .listed ↔
    e.applies check_1f63e24732fc_17 i (words check_1f63e24732fc_17 i) = .yes ∧
    e.fact check_1f63e24732fc_17 i (words check_1f63e24732fc_17 i) = .yes :=
  positive_iff check_1f63e24732fc_17 e i
example : tests check_1f63e24732fc_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十一条（节选）　经依法批准进行野外用火的，应当在批准的时间和地点用火，并符合下列要求：（一）风力和火险等级在三级以下（含三级）；（二）开设必要的防火隔离带；
按共同前提逐项核对前两项归属
-/
def check_e9152350f818_21 : Rule :=
  ⟨"经依法批准进行野外用火的，应当在批准的时间和地点用火，并符合下列要求", .member, "风力和火险等级在三级以下（含三级）", "开设必要的防火隔离带"⟩
theorem rule_e9152350f818_21 (e : Evidence) (i : Position) :
    review check_e9152350f818_21 e i = .listed ↔
    e.applies check_e9152350f818_21 i (words check_e9152350f818_21 i) = .yes ∧
    e.fact check_e9152350f818_21 i (words check_e9152350f818_21 i) = .yes :=
  positive_iff check_e9152350f818_21 e i
example : tests check_e9152350f818_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
