import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十二条（节选）　根据国家规定应当收回国有土地使用权的，由土地所在地的市（州）、县（市、区）人民政府自然资源主管部门拟订方案，报经原批准用地的人民政府或者有批准权的人民政府批准后实施。
报批后单项程序核对
-/
def check_b31370d62281_32 : Rule := ⟨"根据国家规定应当收回国有土地使用权的，由土地所在地的市（州）、县（市、区）人民政府自然资源主管部门拟订方案，", "报经", "原批准用地的人民政府或者有批准权的人民政府", .approval, .implement, none⟩
theorem rule_b31370d62281_32 (e : Evidence) : review check_b31370d62281_32 e = .met ↔ inOrder check_b31370d62281_32 e :=
  ordered_iff check_b31370d62281_32 e
example : tests check_b31370d62281_32 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十三条（节选）　省人民政府林业主管部门根据消耗量低于生长量和森林分类经营管理的原则，编制本行政区域的年采伐限额，经征求国务院林业主管部门意见，报省人民政府批准后公布实施，
报批后两项程序核对
-/
def check_f705b04fed9c_43 : Rule := ⟨"省人民政府林业主管部门根据消耗量低于生长量和森林分类经营管理的原则，编制本行政区域的年采伐限额，经征求国务院林业主管部门意见，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_f705b04fed9c_43 (e : Evidence) : review check_f705b04fed9c_43 e = .met ↔ inOrder check_f705b04fed9c_43 e :=
  ordered_iff check_f705b04fed9c_43 e
example : tests check_f705b04fed9c_43 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第十条（节选）　流域水量分配方案和旱情紧急情况下的水量调度预案，由省人民政府水行政主管部门会同流域内各市人民政府编制，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_ae6cbba6408a_10 : Rule := ⟨"流域水量分配方案和旱情紧急情况下的水量调度预案，由省人民政府水行政主管部门会同流域内各市人民政府编制，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_ae6cbba6408a_10 (e : Evidence) : review check_ae6cbba6408a_10 e = .met ↔ inOrder check_ae6cbba6408a_10 e :=
  ordered_iff check_ae6cbba6408a_10 e
example : tests check_ae6cbba6408a_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十七条（节选）　省人民政府发展改革部门按照国家规定会同有关部门制定适用于本省的失信惩戒措施补充清单，列明惩戒的具体事项、实施对象、实施手段、实施主体、实施依据等内容，报经省人民政府批准后向社会公布，
报批后单项程序核对
-/
def check_8569de9331d4_37 : Rule := ⟨"省人民政府发展改革部门按照国家规定会同有关部门制定适用于本省的失信惩戒措施补充清单，列明惩戒的具体事项、实施对象、实施手段、实施主体、实施依据等内容，", "报经", "省人民政府", .approval, .publicNotice, none⟩
theorem rule_8569de9331d4_37 (e : Evidence) : review check_8569de9331d4_37 e = .met ↔ inOrder check_8569de9331d4_37 e :=
  ordered_iff check_8569de9331d4_37 e
example : tests check_8569de9331d4_37 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第十一条（节选）　防震减灾规划由县级以上人民政府地震工作主管部门和应急管理部门会同有关部门，根据上一级防震减灾规划和本地实际编制，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_6f8d478bc6cb_11 : Rule := ⟨"防震减灾规划由县级以上人民政府地震工作主管部门和应急管理部门会同有关部门，根据上一级防震减灾规划和本地实际编制，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_6f8d478bc6cb_11 (e : Evidence) : review check_6f8d478bc6cb_11 e = .met ↔ inOrder check_6f8d478bc6cb_11 e :=
  ordered_iff check_6f8d478bc6cb_11 e
example : tests check_6f8d478bc6cb_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第十四条（节选）　省级地震监测台网建设规划，由省人民政府地震工作主管部门根据全国地震监测台网总体规划和本省地震监测工作实际需要制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_6f8d478bc6cb_14 : Rule := ⟨"省级地震监测台网建设规划，由省人民政府地震工作主管部门根据全国地震监测台网总体规划和本省地震监测工作实际需要制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_6f8d478bc6cb_14 (e : Evidence) : review check_6f8d478bc6cb_14 e = .met ↔ inOrder check_6f8d478bc6cb_14 e :=
  ordered_iff check_6f8d478bc6cb_14 e
example : tests check_6f8d478bc6cb_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第三十九条（节选）　县级以上人民政府文化和旅游主管部门会同有关部门编制本行政区域非物质文化遗产保护规划，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_3ff8b573fae6_39 : Rule := ⟨"县级以上人民政府文化和旅游主管部门会同有关部门编制本行政区域非物质文化遗产保护规划，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_3ff8b573fae6_39 (e : Evidence) : review check_3ff8b573fae6_39 e = .met ↔ inOrder check_3ff8b573fae6_39 e :=
  ordered_iff check_3ff8b573fae6_39 e
example : tests check_3ff8b573fae6_39 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
