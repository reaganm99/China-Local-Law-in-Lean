import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第二十四条（节选）　市、县（市、区）人民政府及有关部门应当根据企业信用状况，采取差别化监管措施，
根据实际情况办理
-/
def check_e1917e0f8ae2_24 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .circumstance, "根据企业信用状况", "采取差别化监管措施"⟩
theorem rule_e1917e0f8ae2_24 (e : Evidence) :
    review check_e1917e0f8ae2_24 e = .missing ↔ gap check_e1917e0f8ae2_24 e :=
  gap_iff check_e1917e0f8ae2_24 e
example : tests check_e1917e0f8ae2_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十六条（节选）　市、县（市、区）人民政府和台州湾新区管委会应当按照公开、公平、公正的原则，依法确定城市更新实施主体。
依明示要求办理
-/
def check_4464008d9449_16 : Rule := ⟨"市、县（市、区）人民政府和台州湾新区管委会", .instruction, "按照公开、公平、公正的原则", "依法确定城市更新实施主体"⟩
theorem rule_4464008d9449_16 (e : Evidence) :
    review check_4464008d9449_16 e = .missing ↔ gap check_4464008d9449_16 e :=
  gap_iff check_4464008d9449_16 e
example : tests check_4464008d9449_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十二条（节选）　市自然资源和规划主管部门应当根据城市轨道交通建设规划要求，保障换乘枢纽、公交车站、停车场等公用设施用地。
依明示要求办理
-/
def check_b709531ec42e_12 : Rule := ⟨"市自然资源和规划主管部门", .instruction, "根据城市轨道交通建设规划要求", "保障换乘枢纽、公交车站、停车场等公用设施用地"⟩
theorem rule_b709531ec42e_12 (e : Evidence) :
    review check_b709531ec42e_12 e = .missing ↔ gap check_b709531ec42e_12 e :=
  gap_iff check_b709531ec42e_12 e
example : tests check_b709531ec42e_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十七条（节选）　城市轨道交通建设、运营单位应当按照有关环保标准，采取防噪声、防振动措施，
依明示要求办理
-/
def check_b709531ec42e_17 : Rule := ⟨"城市轨道交通建设、运营单位", .instruction, "按照有关环保标准", "采取防噪声、防振动措施"⟩
theorem rule_b709531ec42e_17 (e : Evidence) :
    review check_b709531ec42e_17 e = .missing ↔ gap check_b709531ec42e_17 e :=
  gap_iff check_b709531ec42e_17 e
example : tests check_b709531ec42e_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当根据政府性融资担保机构总体运行情况和各县（市、区）融资担保业务需求，适时补充资本金。
根据实际情况办理
-/
def check_bc11b548a2a2_26 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据政府性融资担保机构总体运行情况和各县（市、区）融资担保业务需求", "适时补充资本金"⟩
theorem rule_bc11b548a2a2_26 (e : Evidence) :
    review check_bc11b548a2a2_26 e = .missing ↔ gap check_bc11b548a2a2_26 e :=
  gap_iff check_bc11b548a2a2_26 e
example : tests check_bc11b548a2a2_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十七条（节选）　市、相关县（市、区）人民政府及其有关部门应当根据浙东唐诗之路文化带建设实施方案，加强对具备传承基础和生产规模的传统工艺项目的扶持，
依明示要求办理
-/
def check_ac19a48ff19b_27 : Rule := ⟨"市、相关县（市、区）人民政府及其有关部门", .instruction, "根据浙东唐诗之路文化带建设实施方案", "加强对具备传承基础和生产规模的传统工艺项目的扶持"⟩
theorem rule_ac19a48ff19b_27 (e : Evidence) :
    review check_ac19a48ff19b_27 e = .missing ↔ gap check_ac19a48ff19b_27 e :=
  gap_iff check_ac19a48ff19b_27 e
example : tests check_ac19a48ff19b_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
