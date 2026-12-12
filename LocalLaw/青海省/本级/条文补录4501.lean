import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第五十条（节选）　依法收回国有土地使用权的，由土地所在地设区的市、县（市）人民政府自然资源主管部门拟订方案，报经原批准用地的人民政府或者有批准权的人民政府批准后实施。
报批后单项程序核对
-/
def check_97e01ac587f5_50 : Rule := ⟨"依法收回国有土地使用权的，由土地所在地设区的市、县（市）人民政府自然资源主管部门拟订方案，", "报经", "原批准用地的人民政府或者有批准权的人民政府", .approval, .implement, none⟩
theorem rule_97e01ac587f5_50 (e : Evidence) : review check_97e01ac587f5_50 e = .met ↔ inOrder check_97e01ac587f5_50 e :=
  ordered_iff check_97e01ac587f5_50 e
example : tests check_97e01ac587f5_50 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第十六条（节选）　对严重超采地区划定地下水限制开采区和禁止开采区，报省人民政府批准后公布执行。
报批后两项程序核对
-/
def check_df3cae04d503_16 : Rule := ⟨"对严重超采地区划定地下水限制开采区和禁止开采区，", "报", "省人民政府", .approval, .publish, some .execute⟩
theorem rule_df3cae04d503_16 (e : Evidence) : review check_df3cae04d503_16 e = .met ↔ inOrder check_df3cae04d503_16 e :=
  ordered_iff check_df3cae04d503_16 e
example : tests check_df3cae04d503_16 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三十条（节选）　省内跨行政区域河流的水量分配方案和旱情紧急情况下的水量调度预案，由其共同的上一级人民政府水行政管理部门会同有关人民政府制定，报本级人民政府批准后执行。
报批后单项程序核对
-/
def check_df3cae04d503_30 : Rule := ⟨"省内跨行政区域河流的水量分配方案和旱情紧急情况下的水量调度预案，由其共同的上一级人民政府水行政管理部门会同有关人民政府制定，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_df3cae04d503_30 (e : Evidence) : review check_df3cae04d503_30 e = .met ↔ inOrder check_df3cae04d503_30 e :=
  ordered_iff check_df3cae04d503_30 e
example : tests check_df3cae04d503_30 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十四条（节选）　乡、民族乡、镇行政区域界线的标准画法图，由省民政和省测绘行政主管部门拟订，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_21a7bf31c675_14 : Rule := ⟨"乡、民族乡、镇行政区域界线的标准画法图，由省民政和省测绘行政主管部门拟订，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_21a7bf31c675_14 (e : Evidence) : review check_21a7bf31c675_14 e = .met ↔ inOrder check_21a7bf31c675_14 e :=
  ordered_iff check_21a7bf31c675_14 e
example : tests check_21a7bf31c675_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第十条（节选）　省级地震监测台网的规划和建设，由省地震工作主管部门根据全国地震监测台网总体规划和本省地震监测工作实际需要制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_53400582515a_10 : Rule := ⟨"省级地震监测台网的规划和建设，由省地震工作主管部门根据全国地震监测台网总体规划和本省地震监测工作实际需要制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_53400582515a_10 (e : Evidence) : review check_53400582515a_10 e = .met ↔ inOrder check_53400582515a_10 e :=
  ordered_iff check_53400582515a_10 e
example : tests check_53400582515a_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
