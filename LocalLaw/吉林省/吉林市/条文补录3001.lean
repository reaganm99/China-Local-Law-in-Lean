import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十八条（节选）　提出罢免案应当写明理由，
明示记载内容核对
-/
def check_f5f90def05f0_38 : Rule := ⟨"提出罢免案", .record, none, "写明", "理由", []⟩
theorem rule_f5f90def05f0_38 (e : Evidence) :
    review check_f5f90def05f0_38 e = .unmet ↔ deficient check_f5f90def05f0_38 e :=
  gap_iff check_f5f90def05f0_38 e
example : tests check_f5f90def05f0_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十九条（节选）　强制执行申请书应当附具补偿金额和专户存储账号、产权调换房屋和周转用房的地点、面积等材料。
附件内容核对
-/
def check_8504fb5c92d5_59 : Rule := ⟨"强制执行申请书", .attach, none, "附具", "补偿金额和专户存储账号、产权调换房屋和周转用房的地点、面积等材料", []⟩
theorem rule_8504fb5c92d5_59 (e : Evidence) :
    review check_8504fb5c92d5_59 e = .unmet ↔ deficient check_8504fb5c92d5_59 e :=
  gap_iff check_8504fb5c92d5_59 e
example : tests check_8504fb5c92d5_59 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十六条（节选）　向市人民代表大会及其常务委员会提出法规案，应当同时提出法规草案文本及其说明，
文书及材料核对
-/
def check_e18200e5f990_56 : Rule := ⟨"向市人民代表大会及其常务委员会提出法规案，", .submit, some "同时", "提出", "法规草案文本及其说明", []⟩
theorem rule_e18200e5f990_56 (e : Evidence) :
    review check_e18200e5f990_56 e = .unmet ↔ deficient check_e18200e5f990_56 e :=
  gap_iff check_e18200e5f990_56 e
example : tests check_e18200e5f990_56 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四十一条（节选）　司法机关、行政机关（预）查封房屋的法律文书和协助执行通知书等，应当详细列明被查封房屋的权利人、房屋坐落位置、用途、面积、查封范围、查封期限等内容。
明示记载内容核对
-/
def check_eb81c31c59b4_41 : Rule := ⟨"司法机关、行政机关（预）查封房屋的法律文书和协助执行通知书等，", .record, some "详细", "列明", "被查封房屋的权利人、房屋坐落位置、用途、面积、查封范围、查封期限等内容", []⟩
theorem rule_eb81c31c59b4_41 (e : Evidence) :
    review check_eb81c31c59b4_41 e = .unmet ↔ deficient check_eb81c31c59b4_41 e :=
  gap_iff check_eb81c31c59b4_41 e
example : tests check_eb81c31c59b4_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十三条（节选）　开发建设单位销售物业时，承诺的物业服务标准和收取的物业服务费用必须明确告知业主（物业买受人）。
说明与告知内容核对
-/
def check_eb7a7c354e0f_33 : Rule := ⟨"开发建设单位销售物业时，承诺的物业服务标准和收取的物业服务费用", .explain, some "明确", "告知", "业主（物业买受人）", []⟩
theorem rule_eb7a7c354e0f_33 (e : Evidence) :
    review check_eb7a7c354e0f_33 e = .unmet ↔ deficient check_eb7a7c354e0f_33 e :=
  gap_iff check_eb7a7c354e0f_33 e
example : tests check_eb7a7c354e0f_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
