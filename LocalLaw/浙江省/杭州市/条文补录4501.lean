import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四十二条（节选）　城市供水价格的制定和调整，由城市公共供水企业向价格主管部门提出书面申请，并抄送城市供水行政主管部门，由价格主管部门依法审核并在履行规定程序后，报经市人民政府批准后实施。
报批后单项程序核对
-/
def check_0d59ff57251f_42 : Rule := ⟨"城市供水价格的制定和调整，由城市公共供水企业向价格主管部门提出书面申请，并抄送城市供水行政主管部门，由价格主管部门依法审核并在履行规定程序后，", "报经", "市人民政府", .approval, .implement, none⟩
theorem rule_0d59ff57251f_42 (e : Evidence) : review check_0d59ff57251f_42 e = .met ↔ inOrder check_0d59ff57251f_42 e :=
  ordered_iff check_0d59ff57251f_42 e
example : tests check_0d59ff57251f_42 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第三十一条（节选）　城市绿化补偿费收费标准，由市财政、价格行政主管部门会同市城市绿化行政主管部门按照省有关规定制定，报市人民政府批准后公布执行。
报批后两项程序核对
-/
def check_1b4dd39acc1e_31 : Rule := ⟨"城市绿化补偿费收费标准，由市财政、价格行政主管部门会同市城市绿化行政主管部门按照省有关规定制定，", "报", "市人民政府", .approval, .publish, some .execute⟩
theorem rule_1b4dd39acc1e_31 (e : Evidence) : review check_1b4dd39acc1e_31 e = .met ↔ inOrder check_1b4dd39acc1e_31 e :=
  ordered_iff check_1b4dd39acc1e_31 e
example : tests check_1b4dd39acc1e_31 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第七条（节选）　户外广告设施和招牌、指示牌设置总体规划由市城乡规划主管部门会同市市容环卫主管部门等有关部门，根据城市总体规划和详细规划编制，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_614877fca674_7 : Rule := ⟨"户外广告设施和招牌、指示牌设置总体规划由市城乡规划主管部门会同市市容环卫主管部门等有关部门，根据城市总体规划和详细规划编制，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_614877fca674_7 (e : Evidence) : review check_614877fca674_7 e = .met ↔ inOrder check_614877fca674_7 e :=
  ordered_iff check_614877fca674_7 e
example : tests check_614877fca674_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第六条（节选）　市商务主管部门会同发展和改革、经济和信息化、规划和自然资源等主管部门编制数字贸易发展规划，报市人民政府批准后组织实施。
报批后单项程序核对
-/
def check_eb661f87f076_6 : Rule := ⟨"市商务主管部门会同发展和改革、经济和信息化、规划和自然资源等主管部门编制数字贸易发展规划，", "报", "市人民政府", .approval, .organize, none⟩
theorem rule_eb661f87f076_6 (e : Evidence) : review check_eb661f87f076_6 e = .met ↔ inOrder check_eb661f87f076_6 e :=
  ordered_iff check_eb661f87f076_6 e
example : tests check_eb661f87f076_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十条（节选）　全市智慧经济发展总体规划由市经济与信息化主管部门会同有关部门根据国家、省和市有关智慧经济发展的要求编制，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_f7d7a0ce10e0_10 : Rule := ⟨"全市智慧经济发展总体规划由市经济与信息化主管部门会同有关部门根据国家、省和市有关智慧经济发展的要求编制，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_f7d7a0ce10e0_10 (e : Evidence) : review check_f7d7a0ce10e0_10 e = .met ↔ inOrder check_f7d7a0ce10e0_10 e :=
  ordered_iff check_f7d7a0ce10e0_10 e
example : tests check_f7d7a0ce10e0_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
