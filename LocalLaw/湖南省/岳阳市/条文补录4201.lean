import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第十四条（节选）　村民符合下列条件之一的，可以以户为单位申请在村庄规划区内建设住房：（一）具备分户条件，确需另立新户建设住房的；（二）现有住房属于危房，需拆除新建的；（三）自愿退出宅基地向村民集中建房点集聚的；（四）因自然灾害、政策性移民等原因，需搬迁安置的；（五）住房因国家建设项目征收或者乡镇、村公共设施和公益事业建设占用的；（六）改善住房条件，需改建、扩建或者拆除新建的；（七）可以申请住房建设的其他情形。
列举条件择一核对
-/
def check_381442d90b91_14 : Rule := ⟨"村民符合", "下列条件之一的，可以以户为单位申请在村庄规划区内建设住房",
    "具备分户条件，确需另立新户建设住房的", "现有住房属于危房，需拆除新建的", ["自愿退出宅基地向村民集中建房点集聚的", "因自然灾害、政策性移民等原因，需搬迁安置的", "住房因国家建设项目征收或者乡镇、村公共设施和公益事业建设占用的", "改善住房条件，需改建、扩建或者拆除新建的", "可以申请住房建设的其他情形"], none⟩
theorem rule_381442d90b91_14 (e : Evidence) :
    review check_381442d90b91_14 e = .triggered ↔ hit check_381442d90b91_14 e :=
  hit_iff check_381442d90b91_14 e
example : tests check_381442d90b91_14 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《岳阳市危险货物道路运输站场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce
原文节选
第八条（节选）　市、县（市、区）人民政府及其相关部门工作人员违反本规定，有下列行为之一的，依法给予处分；构成犯罪的，依照刑法有关规定追究刑事责任：（一）发现违法行为或者重大事故隐患不依法及时查处的；（二）索取、收受他人财物或者谋取其他利益的；（三）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为择一核对
-/
def check_8054b392227b_8 : Rule := ⟨"市、县（市、区）人民政府及其相关部门工作人员违反本规定，有", "下列行为之一的，依法给予处分；构成犯罪的，依照刑法有关规定追究刑事责任",
    "发现违法行为或者重大事故隐患不依法及时查处的", "索取、收受他人财物或者谋取其他利益的", ["其他玩忽职守、滥用职权、徇私舞弊的"], some "其他玩忽职守、滥用职权、徇私舞弊的"⟩
theorem rule_8054b392227b_8 (e : Evidence) :
    review check_8054b392227b_8 e = .triggered ↔ hit check_8054b392227b_8 e :=
  hit_iff check_8054b392227b_8 e
example : tests check_8054b392227b_8 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
