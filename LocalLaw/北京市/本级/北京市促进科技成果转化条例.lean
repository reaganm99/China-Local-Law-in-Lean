import Std

/- 《北京市促进科技成果转化条例》
国家库镜像公布日 2019-11-27，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市促进科技成果转化条例»

/- 原文 · 第四十条
第四十条　研发机构、高等院校、企业及相关人员违反本条例规定，在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、非法牟利的，由市人民政府有关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以五万元以上十万元以下的罚款。给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 4999999, amount40 1 5000000, amount40 1 10000000, amount40 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十二条
第四十二条　科技成果转化服务机构及其从业人员违反本条例规定，故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由市人民政府有关部门依照管理职责责令改正，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以五万元以上十万元以下的罚款；情节严重的，由市场监督管理部门依法吊销营业执照。给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount42 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset42 (fen : Nat) :
    (amount42 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount42, decide_eq_true_eq] <;> omega

example : (amount42 1 4999999, amount42 1 5000000, amount42 1 10000000, amount42 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市促进科技成果转化条例»


/- 《北京市促进科技成果转化条例》
北京市人民代表大会常务委员会 · 索引公布日 2019-11-27，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
-/

namespace LocalLaw.«北京市».«本级».«北京市促进科技成果转化条例».Extra44

/- 原文
第四十四条　本条例有关研发机构、高等院校的规定，适用于政府设立的医疗卫生机构。
-/

/- 政府设立医疗卫生机构准用条款。有关研发机构及高等院校的规定适用于政府设立的医疗卫生机构 -/
def technologyTransferPublicHealthInstitutionApplication (governmentEstablished medicalHealthInstitution researchInstituteOrUniversityProvision : Bool) : Bool :=
  governmentEstablished && medicalHealthInstitution && researchInstituteOrUniversityProvision

theorem technologyTransferPublicHealthInstitutionApplicationBoundary :
    technologyTransferPublicHealthInstitutionApplication true true true = true ∧ technologyTransferPublicHealthInstitutionApplication true true false = false := by decide

example : technologyTransferPublicHealthInstitutionApplication true true true = true := by decide
example : technologyTransferPublicHealthInstitutionApplication true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市促进科技成果转化条例».Extra44
