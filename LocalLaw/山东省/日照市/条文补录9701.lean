import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_7c2358d84109_56 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_7c2358d84109_56 (e : Evidence) :
    (review check_7c2358d84109_56 e = present check_7c2358d84109_56.mode ↔ eligible check_7c2358d84109_56 e ∧
      e.confirms check_7c2358d84109_56.conduct = .yes ∧ e.refutes check_7c2358d84109_56.conduct = .no) ∧
    (review check_7c2358d84109_56 e = absent check_7c2358d84109_56.mode ↔ eligible check_7c2358d84109_56 e ∧
      e.confirms check_7c2358d84109_56.conduct = .no ∧ e.refutes check_7c2358d84109_56.conduct = .yes) ∧
    (review check_7c2358d84109_56 e = .conflict ↔ eligible check_7c2358d84109_56 e ∧
      e.confirms check_7c2358d84109_56.conduct = .yes ∧ e.refutes check_7c2358d84109_56.conduct = .yes) :=
  outcomes check_7c2358d84109_56 e
example : tests check_7c2358d84109_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十九条（节选）　具备对公众开放条件的文物保护单位和文物收藏单位，可以允许参观、游览和科学研究。
可选事项正反记录核对
-/
def check_02008b6a3c1d_29 : Rule :=
  ⟨"具备对公众开放条件的文物保护单位和文物收藏单位，", .choice, "允许参观、游览和科学研究"⟩
theorem rule_02008b6a3c1d_29 (e : Evidence) :
    (review check_02008b6a3c1d_29 e = present check_02008b6a3c1d_29.mode ↔ eligible check_02008b6a3c1d_29 e ∧
      e.confirms check_02008b6a3c1d_29.conduct = .yes ∧ e.refutes check_02008b6a3c1d_29.conduct = .no) ∧
    (review check_02008b6a3c1d_29 e = absent check_02008b6a3c1d_29.mode ↔ eligible check_02008b6a3c1d_29 e ∧
      e.confirms check_02008b6a3c1d_29.conduct = .no ∧ e.refutes check_02008b6a3c1d_29.conduct = .yes) ∧
    (review check_02008b6a3c1d_29 e = .conflict ↔ eligible check_02008b6a3c1d_29 e ∧
      e.confirms check_02008b6a3c1d_29.conduct = .yes ∧ e.refutes check_02008b6a3c1d_29.conduct = .yes) :=
  outcomes check_02008b6a3c1d_29 e
example : tests check_02008b6a3c1d_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第十九条（节选）　优化利用区域应当集中布局确需占用海岸带的建设项目，严格控制占用海岸线长度，提高投资强度和利用效率，优化海岸线开发利用格局。
应为事项正反记录核对
-/
def check_12cac828da32_19 : Rule :=
  ⟨"优化利用区域", .duty, "集中布局确需占用海岸带的建设项目，严格控制占用海岸线长度，提高投资强度和利用效率，优化海岸线开发利用格局"⟩
theorem rule_12cac828da32_19 (e : Evidence) :
    (review check_12cac828da32_19 e = present check_12cac828da32_19.mode ↔ eligible check_12cac828da32_19 e ∧
      e.confirms check_12cac828da32_19.conduct = .yes ∧ e.refutes check_12cac828da32_19.conduct = .no) ∧
    (review check_12cac828da32_19 e = absent check_12cac828da32_19.mode ↔ eligible check_12cac828da32_19 e ∧
      e.confirms check_12cac828da32_19.conduct = .no ∧ e.refutes check_12cac828da32_19.conduct = .yes) ∧
    (review check_12cac828da32_19 e = .conflict ↔ eligible check_12cac828da32_19 e ∧
      e.confirms check_12cac828da32_19.conduct = .yes ∧ e.refutes check_12cac828da32_19.conduct = .yes) :=
  outcomes check_12cac828da32_19 e
example : tests check_12cac828da32_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十条（节选）　围填海活动应当执行法律、法规和国家有关规定。
应为事项正反记录核对
-/
def check_12cac828da32_20 : Rule :=
  ⟨"围填海活动", .duty, "执行法律、法规和国家有关规定"⟩
theorem rule_12cac828da32_20 (e : Evidence) :
    (review check_12cac828da32_20 e = present check_12cac828da32_20.mode ↔ eligible check_12cac828da32_20 e ∧
      e.confirms check_12cac828da32_20.conduct = .yes ∧ e.refutes check_12cac828da32_20.conduct = .no) ∧
    (review check_12cac828da32_20 e = absent check_12cac828da32_20.mode ↔ eligible check_12cac828da32_20 e ∧
      e.confirms check_12cac828da32_20.conduct = .no ∧ e.refutes check_12cac828da32_20.conduct = .yes) ∧
    (review check_12cac828da32_20 e = .conflict ↔ eligible check_12cac828da32_20 e ∧
      e.confirms check_12cac828da32_20.conduct = .yes ∧ e.refutes check_12cac828da32_20.conduct = .yes) :=
  outcomes check_12cac828da32_20 e
example : tests check_12cac828da32_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十五条（节选）　因公共利益或者国家安全需要提前收回海域使用权的，应当根据海域使用权人已使用的年限和海域的实际情况等给予相应的补偿。
应为事项正反记录核对
-/
def check_8be92b1744b7_15 : Rule :=
  ⟨"因公共利益或者国家安全需要提前收回海域使用权的，", .duty, "根据海域使用权人已使用的年限和海域的实际情况等给予相应的补偿"⟩
theorem rule_8be92b1744b7_15 (e : Evidence) :
    (review check_8be92b1744b7_15 e = present check_8be92b1744b7_15.mode ↔ eligible check_8be92b1744b7_15 e ∧
      e.confirms check_8be92b1744b7_15.conduct = .yes ∧ e.refutes check_8be92b1744b7_15.conduct = .no) ∧
    (review check_8be92b1744b7_15 e = absent check_8be92b1744b7_15.mode ↔ eligible check_8be92b1744b7_15 e ∧
      e.confirms check_8be92b1744b7_15.conduct = .no ∧ e.refutes check_8be92b1744b7_15.conduct = .yes) ∧
    (review check_8be92b1744b7_15 e = .conflict ↔ eligible check_8be92b1744b7_15 e ∧
      e.confirms check_8be92b1744b7_15.conduct = .yes ∧ e.refutes check_8be92b1744b7_15.conduct = .yes) :=
  outcomes check_8be92b1744b7_15 e
example : tests check_8be92b1744b7_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第二十一条（节选）　必要时，乡镇人民政府、街道办事处，村民委员会、居民委员会应当给予指导。
应为事项正反记录核对
-/
def check_72c390d7a7aa_21 : Rule :=
  ⟨"必要时，乡镇人民政府、街道办事处，村民委员会、居民委员会", .duty, "给予指导"⟩
theorem rule_72c390d7a7aa_21 (e : Evidence) :
    (review check_72c390d7a7aa_21 e = present check_72c390d7a7aa_21.mode ↔ eligible check_72c390d7a7aa_21 e ∧
      e.confirms check_72c390d7a7aa_21.conduct = .yes ∧ e.refutes check_72c390d7a7aa_21.conduct = .no) ∧
    (review check_72c390d7a7aa_21 e = absent check_72c390d7a7aa_21.mode ↔ eligible check_72c390d7a7aa_21 e ∧
      e.confirms check_72c390d7a7aa_21.conduct = .no ∧ e.refutes check_72c390d7a7aa_21.conduct = .yes) ∧
    (review check_72c390d7a7aa_21 e = .conflict ↔ eligible check_72c390d7a7aa_21 e ∧
      e.confirms check_72c390d7a7aa_21.conduct = .yes ∧ e.refutes check_72c390d7a7aa_21.conduct = .yes) :=
  outcomes check_72c390d7a7aa_21 e
example : tests check_72c390d7a7aa_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第二十九条（节选）　业主大会会议表决结果和决定应当以书面形式向全体业主公告。
应为事项正反记录核对
-/
def check_72c390d7a7aa_29 : Rule :=
  ⟨"业主大会会议表决结果和决定", .duty, "以书面形式向全体业主公告"⟩
theorem rule_72c390d7a7aa_29 (e : Evidence) :
    (review check_72c390d7a7aa_29 e = present check_72c390d7a7aa_29.mode ↔ eligible check_72c390d7a7aa_29 e ∧
      e.confirms check_72c390d7a7aa_29.conduct = .yes ∧ e.refutes check_72c390d7a7aa_29.conduct = .no) ∧
    (review check_72c390d7a7aa_29 e = absent check_72c390d7a7aa_29.mode ↔ eligible check_72c390d7a7aa_29 e ∧
      e.confirms check_72c390d7a7aa_29.conduct = .no ∧ e.refutes check_72c390d7a7aa_29.conduct = .yes) ∧
    (review check_72c390d7a7aa_29 e = .conflict ↔ eligible check_72c390d7a7aa_29 e ∧
      e.confirms check_72c390d7a7aa_29.conduct = .yes ∧ e.refutes check_72c390d7a7aa_29.conduct = .yes) :=
  outcomes check_72c390d7a7aa_29 e
example : tests check_72c390d7a7aa_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
