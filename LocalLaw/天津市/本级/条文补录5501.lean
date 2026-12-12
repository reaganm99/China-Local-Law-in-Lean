import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第二条（节选）　企业应当依法实行民主管理，保障职工通过职工大会或者职工代表大会参与企业民主管理。
依法履行事项核对
-/
def check_4b0d181c5d4e_2 : Rule := ⟨"", "企业", .duty, "实行民主管理，保障职工通过职工大会或者职工代表大会参与企业民主管理"⟩
theorem rule_4b0d181c5d4e_2 (e : Evidence) :
    review check_4b0d181c5d4e_2 e = .confirmed ↔ verified check_4b0d181c5d4e_2 e :=
  verified_iff check_4b0d181c5d4e_2 e
example : tests check_4b0d181c5d4e_2 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十八条（节选）　本市维护公平竞争的市场秩序，反对垄断和不正当竞争，对达成垄断协议、滥用市场支配地位、滥用行政权力排除限制竞争以及不正当竞争等行为，有关部门应当依法开展调查和处理。
依法履行事项核对
-/
def check_f1fa9058ea0b_28 : Rule := ⟨"本市维护公平竞争的市场秩序，反对垄断和不正当竞争，对达成垄断协议、滥用市场支配地位、滥用行政权力排除限制竞争以及不正当竞争等行为，", "有关部门", .duty, "开展调查和处理"⟩
theorem rule_f1fa9058ea0b_28 (e : Evidence) :
    review check_f1fa9058ea0b_28 e = .confirmed ↔ verified check_f1fa9058ea0b_28 e :=
  verified_iff check_f1fa9058ea0b_28 e
example : tests check_f1fa9058ea0b_28 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十四条（节选）　市住房公积金管理中心违反财政法规的，由市财政部门依法给予行政处罚。
依法办理主体核对
-/
def check_545467a8a381_54 : Rule := ⟨"市住房公积金管理中心违反财政法规的，", "市财政部门", .assigned, "给予行政处罚"⟩
theorem rule_545467a8a381_54 (e : Evidence) :
    review check_545467a8a381_54 e = .confirmed ↔ verified check_545467a8a381_54 e :=
  verified_iff check_545467a8a381_54 e
example : tests check_545467a8a381_54 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第三十六条（节选）　不占用永久基本农田的，根据国务院授权由市人民政府依法批准。
依法办理主体核对
-/
def check_a4b35057b5bb_36 : Rule := ⟨"不占用永久基本农田的，根据国务院授权", "市人民政府", .assigned, "批准"⟩
theorem rule_a4b35057b5bb_36 (e : Evidence) :
    review check_a4b35057b5bb_36 e = .confirmed ↔ verified check_a4b35057b5bb_36 e :=
  verified_iff check_a4b35057b5bb_36 e
example : tests check_a4b35057b5bb_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十五条（节选）　地方性法规草案设定行政许可、行政处罚、行政强制等内容的，起草单位应当依法采取听证会、论证会等形式广泛听取意见，并由提案人向市人民代表大会或者常务委员会说明设定该内容的必要性、对经济社会可能产生的影响以及听取和采纳意见的情况。
依法履行事项核对
-/
def check_2f5eb3d9452c_55 : Rule := ⟨"地方性法规草案设定行政许可、行政处罚、行政强制等内容的，", "起草单位", .duty, "采取听证会、论证会等形式广泛听取意见，并由提案人向市人民代表大会或者常务委员会说明设定该内容的必要性、对经济社会可能产生的影响以及听取和采纳意见的情况"⟩
theorem rule_2f5eb3d9452c_55 (e : Evidence) :
    review check_2f5eb3d9452c_55 e = .confirmed ↔ verified check_2f5eb3d9452c_55 e :=
  verified_iff check_2f5eb3d9452c_55 e
example : tests check_2f5eb3d9452c_55 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十六条（节选）　市场主体在住所或者主要经营场所申报登记中以作出虚假承诺等欺诈手段隐瞒重要事实取得登记的，由市场监督管理部门依法进行处理。
依法办理主体核对
-/
def check_7ca75783b055_16 : Rule := ⟨"市场主体在住所或者主要经营场所申报登记中以作出虚假承诺等欺诈手段隐瞒重要事实取得登记的，", "市场监督管理部门", .assigned, "进行处理"⟩
theorem rule_7ca75783b055_16 (e : Evidence) :
    review check_7ca75783b055_16 e = .confirmed ↔ verified check_7ca75783b055_16 e :=
  verified_iff check_7ca75783b055_16 e
example : tests check_7ca75783b055_16 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二十条（节选）　用卡场景业务主管部门应当依法为京津冀一卡通应用管理提供信息系统对接和业务数据支持。
依法履行事项核对
-/
def check_40bc20663135_20 : Rule := ⟨"", "用卡场景业务主管部门", .duty, "为京津冀一卡通应用管理提供信息系统对接和业务数据支持"⟩
theorem rule_40bc20663135_20 (e : Evidence) :
    review check_40bc20663135_20 e = .confirmed ↔ verified check_40bc20663135_20 e :=
  verified_iff check_40bc20663135_20 e
example : tests check_40bc20663135_20 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第四十一条（节选）　学校和企业骗取、套取政府职业教育产教融合奖励补助或者财政、金融、税收、用地等优惠的，由有关主管部门依法予以处理，相关信息纳入信用信息共享平台和市场主体信用信息公示系统，记入相关单位和个人的信用档案。
依法办理主体核对
-/
def check_d81165adba48_41 : Rule := ⟨"学校和企业骗取、套取政府职业教育产教融合奖励补助或者财政、金融、税收、用地等优惠的，", "有关主管部门", .assigned, "予以处理，相关信息纳入信用信息共享平台和市场主体信用信息公示系统，记入相关单位和个人的信用档案"⟩
theorem rule_d81165adba48_41 (e : Evidence) :
    review check_d81165adba48_41 e = .confirmed ↔ verified check_d81165adba48_41 e :=
  verified_iff check_d81165adba48_41 e
example : tests check_d81165adba48_41 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
