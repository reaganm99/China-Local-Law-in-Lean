import Std

/- 《北京市实施《中华人民共和国母婴保健法》办法》
国家库镜像公布日 2021-03-12，施行日 2021-03-12
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国母婴保健法》办法»

/- 原文 · 第三十六条
第三十六条　未取得市、区卫生健康部门颁发的有关合格证书，有母婴保健法第三十五条所列行为之一的，由市、区卫生健康部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款。
-/

/-- 1 号「五千元以上二万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 499999, amount36 1 500000, amount36 1 2000000, amount36 1 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国母婴保健法》办法»


/- 《北京市实施《中华人民共和国母婴保健法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2021-03-12，施行日 2021-03-12
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国母婴保健法》办法».Extra29

/- 原文
第二十九条　从事母婴保健法规定的婚前医学检查、遗传病诊断、产前诊断的单位，必须经市卫生健康部门批准，并领取专项技术服务许可证，其专业技术人员必须领取专项技术服务合格证。
从事母婴保健法规定的结扎手术、终止妊娠手术的单位必须经所在区卫生健康部门批准，并领取专项技术服务许可证，其专业技术人员必须领取专项技术服务合格证。
-/

/- 母婴专项服务的批准与人员证件。列明服务单位须有市或所在区卫健部门相应批准和专项许可证，从业技术人员须有专项合格证 -/
def maternalHealthServiceAdministrativeCredentials (listedMaternalHealthService approvalByStatutorilyCompetentAuthority institutionalLicense practitionerCertificate : Bool) : Bool :=
  listedMaternalHealthService && approvalByStatutorilyCompetentAuthority && institutionalLicense && practitionerCertificate

theorem maternalHealthServiceAdministrativeCredentialsBoundary :
    maternalHealthServiceAdministrativeCredentials true true true true = true ∧ maternalHealthServiceAdministrativeCredentials true true true false = false := by decide

example : maternalHealthServiceAdministrativeCredentials true true true true = true := by decide
example : maternalHealthServiceAdministrativeCredentials true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国母婴保健法》办法».Extra29
