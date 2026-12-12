import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第十条（节选）　住宅专项维修资金的具体交存标准，由市、县（市）住房和城乡建设主管部门会同财政等有关部门，按照国家和本省的有关规定确定，报市、县（市）人民政府批准后公布，
报批后单项程序核对
-/
def check_a7b399073dfb_10 : Rule := ⟨"住宅专项维修资金的具体交存标准，由市、县（市）住房和城乡建设主管部门会同财政等有关部门，按照国家和本省的有关规定确定，", "报", "市、县（市）人民政府", .approval, .publish, none⟩
theorem rule_a7b399073dfb_10 (e : Evidence) : review check_a7b399073dfb_10 e = .met ↔ inOrder check_a7b399073dfb_10 e :=
  ordered_iff check_a7b399073dfb_10 e
example : tests check_a7b399073dfb_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第五条（节选）　市城乡规划主管部门会同市教育主管部门确定中学、小学、幼儿园建设用地规划红线，报经市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_1979440c2432_5 : Rule := ⟨"市城乡规划主管部门会同市教育主管部门确定中学、小学、幼儿园建设用地规划红线，", "报经", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_1979440c2432_5 (e : Evidence) : review check_1979440c2432_5 e = .met ↔ inOrder check_1979440c2432_5 e :=
  ordered_iff check_1979440c2432_5 e
example : tests check_1979440c2432_5 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第八条（节选）　城市排水设施行政主管部门应根据城市建设总体规划和城市排水专业规划编制年度排水设施建设计划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_148c18c0bd02_8 : Rule := ⟨"城市排水设施行政主管部门应根据城市建设总体规划和城市排水专业规划编制年度排水设施建设计划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_148c18c0bd02_8 (e : Evidence) : review check_148c18c0bd02_8 e = .met ↔ inOrder check_148c18c0bd02_8 e :=
  ordered_iff check_148c18c0bd02_8 e
example : tests check_148c18c0bd02_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第四条（节选）　闽江河道福州段防洪岸线规划由市人民政府组织编制，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_934be0f954a0_4 : Rule := ⟨"闽江河道福州段防洪岸线规划由市人民政府组织编制，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_934be0f954a0_4 (e : Evidence) : review check_934be0f954a0_4 e = .met ↔ inOrder check_934be0f954a0_4 e :=
  ordered_iff check_934be0f954a0_4 e
example : tests check_934be0f954a0_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十一条（节选）　市蔬菜行政主管部门应会同有关部门，按年度编制蔬菜基地开发建设及其资金安排计划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_32a5609c54be_11 : Rule := ⟨"市蔬菜行政主管部门应会同有关部门，按年度编制蔬菜基地开发建设及其资金安排计划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_32a5609c54be_11 (e : Evidence) : review check_32a5609c54be_11 e = .met ↔ inOrder check_32a5609c54be_11 e :=
  ordered_iff check_32a5609c54be_11 e
example : tests check_32a5609c54be_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
