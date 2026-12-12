import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第四条（节选）　停车场的建设实行统一规划和谁投资、谁受益的原则。
并列原则分项复核
-/
def check_e77d893e5646_4 : Rule :=
  ⟨"停车场的建设", "实行", "统一规划和谁投资", "谁受益", []⟩
theorem rule_e77d893e5646_4 (e : Evidence) :
    review check_e77d893e5646_4 e = .met ↔ confirmed check_e77d893e5646_4 e :=
  met_iff check_e77d893e5646_4 e
example : tests check_e77d893e5646_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三条（节选）　学校安全应当贯彻以人为本、安全第一、预防为主的原则。
多项原则分项复核
-/
def check_63f3a9233628_3 : Rule :=
  ⟨"学校安全应当", "贯彻", "以人为本", "安全第一", ["预防为主"]⟩
theorem rule_63f3a9233628_3 (e : Evidence) :
    review check_63f3a9233628_3 e = .met ↔ confirmed check_63f3a9233628_3 e :=
  met_iff check_63f3a9233628_3 e
example : tests check_63f3a9233628_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二条（节选）　节约用水遵循统一规划、总量控制、计划用水、综合利用、讲究效益的原则。
多项原则分项复核
-/
def check_cbe905faf8ac_2 : Rule :=
  ⟨"节约用水", "遵循", "统一规划", "总量控制", ["计划用水", "综合利用", "讲究效益"]⟩
theorem rule_cbe905faf8ac_2 (e : Evidence) :
    review check_cbe905faf8ac_2 e = .met ↔ confirmed check_cbe905faf8ac_2 e :=
  met_iff check_cbe905faf8ac_2 e
example : tests check_cbe905faf8ac_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
