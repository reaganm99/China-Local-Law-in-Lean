import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三十三条（节选）　城镇开发边界内依据详细规划开展城镇集中建设。
明示办理依据和办理记录
-/
def check_394abda6a156_33 : Rule :=
  ⟨"城镇开发边界内", .standard, "依据详细规划", "开展城镇集中建设"⟩
theorem rule_394abda6a156_33 (e : Evidence) :
    review check_394abda6a156_33 e = .recorded ↔ e.scope check_394abda6a156_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_394abda6a156_33 e = .yes ∧ e.record check_394abda6a156_33.action = .yes ∧
      e.follows check_394abda6a156_33.basis check_394abda6a156_33.action = .yes :=
  recorded_iff check_394abda6a156_33 e
example : tests check_394abda6a156_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第五十五条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_c864b564e634_55 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_c864b564e634_55 (e : Evidence) :
    review check_c864b564e634_55 e = .recorded ↔ e.scope check_c864b564e634_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c864b564e634_55 e = .yes ∧ e.record check_c864b564e634_55.action = .yes ∧
      e.follows check_c864b564e634_55.basis check_c864b564e634_55.action = .yes :=
  recorded_iff check_c864b564e634_55 e
example : tests check_c864b564e634_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第五十二条（节选）　地下空间的房地产登记依照本办法办理。
明示办理依据和办理记录
-/
def check_05334fdfe300_52 : Rule :=
  ⟨"地下空间的房地产登记", .standard, "依照本办法", "办理"⟩
theorem rule_05334fdfe300_52 (e : Evidence) :
    review check_05334fdfe300_52 e = .recorded ↔ e.scope check_05334fdfe300_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_05334fdfe300_52 e = .yes ∧ e.record check_05334fdfe300_52.action = .yes ∧
      e.follows check_05334fdfe300_52.basis check_05334fdfe300_52.action = .yes :=
  recorded_iff check_05334fdfe300_52 e
example : tests check_05334fdfe300_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十条（节选）　宗教活动场所用水、用电、用气以及安装固定电话、有线（数字）电视、宽带互联网等，按照国家和省、市有关优惠政策予以减免。
明示办理依据和办理记录
-/
def check_e73e734fcea9_20 : Rule :=
  ⟨"宗教活动场所用水、用电、用气以及安装固定电话、有线（数字）电视、宽带互联网等，", .standard, "按照国家和省、市有关优惠政策", "予以减免"⟩
theorem rule_e73e734fcea9_20 (e : Evidence) :
    review check_e73e734fcea9_20 e = .recorded ↔ e.scope check_e73e734fcea9_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e73e734fcea9_20 e = .yes ∧ e.record check_e73e734fcea9_20.action = .yes ∧
      e.follows check_e73e734fcea9_20.basis check_e73e734fcea9_20.action = .yes :=
  recorded_iff check_e73e734fcea9_20 e
example : tests check_e73e734fcea9_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十九条（节选）　（二）按照有关技术标准和规范对井盖、泵站、污水处理等设施设置清晰、统一的标识。
明示办理依据和办理记录
-/
def check_a15888d3b283_39 : Rule :=
  ⟨"（二）", .standard, "按照有关技术标准和规范", "对井盖、泵站、污水处理等设施设置清晰、统一的标识"⟩
theorem rule_a15888d3b283_39 (e : Evidence) :
    review check_a15888d3b283_39 e = .recorded ↔ e.scope check_a15888d3b283_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a15888d3b283_39 e = .yes ∧ e.record check_a15888d3b283_39.action = .yes ∧
      e.follows check_a15888d3b283_39.basis check_a15888d3b283_39.action = .yes :=
  recorded_iff check_a15888d3b283_39 e
example : tests check_a15888d3b283_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第五十四条（节选）　园林行政管理部门以及区人民政府指定的行政管理部门或者镇人民政府、街道办事处依照《广州市公共休闲场地安全管理规定》的相关规定，对公共休闲场地内的电动自行车进行管理和查处。
明示办理依据和办理记录
-/
def check_4d4de3aad202_54 : Rule :=
  ⟨"园林行政管理部门以及区人民政府指定的行政管理部门或者镇人民政府、街道办事处", .standard, "依照《广州市公共休闲场地安全管理规定》的相关规定", "对公共休闲场地内的电动自行车进行管理和查处"⟩
theorem rule_4d4de3aad202_54 (e : Evidence) :
    review check_4d4de3aad202_54 e = .recorded ↔ e.scope check_4d4de3aad202_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4d4de3aad202_54 e = .yes ∧ e.record check_4d4de3aad202_54.action = .yes ∧
      e.follows check_4d4de3aad202_54.basis check_4d4de3aad202_54.action = .yes :=
  recorded_iff check_4d4de3aad202_54 e
example : tests check_4d4de3aad202_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第二条（节选）　风景名胜区、外围保护地带和核心保护区的面积与界线按照国务院批准的白云山风景名胜区总体规划确定。
明示办理依据和办理记录
-/
def check_3eb914793bf4_2 : Rule :=
  ⟨"风景名胜区、外围保护地带和核心保护区的面积与界线", .standard, "按照国务院批准的白云山风景名胜区总体规划", "确定"⟩
theorem rule_3eb914793bf4_2 (e : Evidence) :
    review check_3eb914793bf4_2 e = .recorded ↔ e.scope check_3eb914793bf4_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3eb914793bf4_2 e = .yes ∧ e.record check_3eb914793bf4_2.action = .yes ∧
      e.follows check_3eb914793bf4_2.basis check_3eb914793bf4_2.action = .yes :=
  recorded_iff check_3eb914793bf4_2 e
example : tests check_3eb914793bf4_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
