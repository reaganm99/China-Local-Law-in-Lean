import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第三条（节选）　江西阳际峰保护区建设应当坚持生态保护第一、统筹保护和发展，坚持因地制宜、突出特色，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一。
应为事项正反记录核对
-/
def check_af16bb8c4a13_3 : Rule :=
  ⟨"江西阳际峰保护区建设", .duty, "坚持生态保护第一、统筹保护和发展，坚持因地制宜、突出特色，构建政府主导、多方参与、社会共享的机制，实现生态保护、绿色发展、民生改善相统一"⟩
theorem rule_af16bb8c4a13_3 (e : Evidence) :
    (review check_af16bb8c4a13_3 e = present check_af16bb8c4a13_3.mode ↔ eligible check_af16bb8c4a13_3 e ∧
      e.confirms check_af16bb8c4a13_3.conduct = .yes ∧ e.refutes check_af16bb8c4a13_3.conduct = .no) ∧
    (review check_af16bb8c4a13_3 e = absent check_af16bb8c4a13_3.mode ↔ eligible check_af16bb8c4a13_3 e ∧
      e.confirms check_af16bb8c4a13_3.conduct = .no ∧ e.refutes check_af16bb8c4a13_3.conduct = .yes) ∧
    (review check_af16bb8c4a13_3 e = .conflict ↔ eligible check_af16bb8c4a13_3 e ∧
      e.confirms check_af16bb8c4a13_3.conduct = .yes ∧ e.refutes check_af16bb8c4a13_3.conduct = .yes) :=
  outcomes check_af16bb8c4a13_3 e
example : tests check_af16bb8c4a13_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第三十条（节选）　鹰潭市、贵溪市人民政府及保护区管理机构应当将当地生态优势转化为发展优势，发展森林旅游、森林康养、林下经济等特色优势产业，实现江西阳际峰保护区生态产品价值，加强江西阳际峰保护区与周边地区的绿色合作，共享绿色发展成果。
应为事项正反记录核对
-/
def check_af16bb8c4a13_30 : Rule :=
  ⟨"鹰潭市、贵溪市人民政府及保护区管理机构", .duty, "将当地生态优势转化为发展优势，发展森林旅游、森林康养、林下经济等特色优势产业，实现江西阳际峰保护区生态产品价值，加强江西阳际峰保护区与周边地区的绿色合作，共享绿色发展成果"⟩
theorem rule_af16bb8c4a13_30 (e : Evidence) :
    (review check_af16bb8c4a13_30 e = present check_af16bb8c4a13_30.mode ↔ eligible check_af16bb8c4a13_30 e ∧
      e.confirms check_af16bb8c4a13_30.conduct = .yes ∧ e.refutes check_af16bb8c4a13_30.conduct = .no) ∧
    (review check_af16bb8c4a13_30 e = absent check_af16bb8c4a13_30.mode ↔ eligible check_af16bb8c4a13_30 e ∧
      e.confirms check_af16bb8c4a13_30.conduct = .no ∧ e.refutes check_af16bb8c4a13_30.conduct = .yes) ∧
    (review check_af16bb8c4a13_30 e = .conflict ↔ eligible check_af16bb8c4a13_30 e ∧
      e.confirms check_af16bb8c4a13_30.conduct = .yes ∧ e.refutes check_af16bb8c4a13_30.conduct = .yes) :=
  outcomes check_af16bb8c4a13_30 e
example : tests check_af16bb8c4a13_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第十三条（节选）　惠企政策资金应当通过平台企业服务专区兑现。
应为事项正反记录核对
-/
def check_cb71a0211777_13 : Rule :=
  ⟨"惠企政策资金", .duty, "通过平台企业服务专区兑现"⟩
theorem rule_cb71a0211777_13 (e : Evidence) :
    (review check_cb71a0211777_13 e = present check_cb71a0211777_13.mode ↔ eligible check_cb71a0211777_13 e ∧
      e.confirms check_cb71a0211777_13.conduct = .yes ∧ e.refutes check_cb71a0211777_13.conduct = .no) ∧
    (review check_cb71a0211777_13 e = absent check_cb71a0211777_13.mode ↔ eligible check_cb71a0211777_13 e ∧
      e.confirms check_cb71a0211777_13.conduct = .no ∧ e.refutes check_cb71a0211777_13.conduct = .yes) ∧
    (review check_cb71a0211777_13 e = .conflict ↔ eligible check_cb71a0211777_13 e ∧
      e.confirms check_cb71a0211777_13.conduct = .yes ∧ e.refutes check_cb71a0211777_13.conduct = .yes) :=
  outcomes check_cb71a0211777_13 e
example : tests check_cb71a0211777_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第十三条（节选）　建设工地扬尘污染防治监督管理部门应当运用信息化技术，对建设工地扬尘污染实施动态监管，并与生态环境主管部门互联互通、信息共享。
应为事项正反记录核对
-/
def check_344396f4155e_13 : Rule :=
  ⟨"建设工地扬尘污染防治监督管理部门", .duty, "运用信息化技术，对建设工地扬尘污染实施动态监管，并与生态环境主管部门互联互通、信息共享"⟩
theorem rule_344396f4155e_13 (e : Evidence) :
    (review check_344396f4155e_13 e = present check_344396f4155e_13.mode ↔ eligible check_344396f4155e_13 e ∧
      e.confirms check_344396f4155e_13.conduct = .yes ∧ e.refutes check_344396f4155e_13.conduct = .no) ∧
    (review check_344396f4155e_13 e = absent check_344396f4155e_13.mode ↔ eligible check_344396f4155e_13 e ∧
      e.confirms check_344396f4155e_13.conduct = .no ∧ e.refutes check_344396f4155e_13.conduct = .yes) ∧
    (review check_344396f4155e_13 e = .conflict ↔ eligible check_344396f4155e_13 e ∧
      e.confirms check_344396f4155e_13.conduct = .yes ∧ e.refutes check_344396f4155e_13.conduct = .yes) :=
  outcomes check_344396f4155e_13 e
example : tests check_344396f4155e_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第三条（节选）　海绵城市规划建设管理应当坚持生态优先、规划引领，政府引导、社会参与，全域一体、系统推进的原则。
应为事项正反记录核对
-/
def check_d0f5bd8db979_3 : Rule :=
  ⟨"海绵城市规划建设管理", .duty, "坚持生态优先、规划引领，政府引导、社会参与，全域一体、系统推进的原则"⟩
theorem rule_d0f5bd8db979_3 (e : Evidence) :
    (review check_d0f5bd8db979_3 e = present check_d0f5bd8db979_3.mode ↔ eligible check_d0f5bd8db979_3 e ∧
      e.confirms check_d0f5bd8db979_3.conduct = .yes ∧ e.refutes check_d0f5bd8db979_3.conduct = .no) ∧
    (review check_d0f5bd8db979_3 e = absent check_d0f5bd8db979_3.mode ↔ eligible check_d0f5bd8db979_3 e ∧
      e.confirms check_d0f5bd8db979_3.conduct = .no ∧ e.refutes check_d0f5bd8db979_3.conduct = .yes) ∧
    (review check_d0f5bd8db979_3 e = .conflict ↔ eligible check_d0f5bd8db979_3 e ∧
      e.confirms check_d0f5bd8db979_3.conduct = .yes ∧ e.refutes check_d0f5bd8db979_3.conduct = .yes) :=
  outcomes check_d0f5bd8db979_3 e
example : tests check_d0f5bd8db979_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第十条（节选）　市人民代表大会常务委员会主任会议应当于每届任期的第一年通过本届立法规划项目库，于每年第四季度通过下一年度立法计划。
应为事项正反记录核对
-/
def check_ac889c8e4b5b_10 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议", .duty, "于每届任期的第一年通过本届立法规划项目库，于每年第四季度通过下一年度立法计划"⟩
theorem rule_ac889c8e4b5b_10 (e : Evidence) :
    (review check_ac889c8e4b5b_10 e = present check_ac889c8e4b5b_10.mode ↔ eligible check_ac889c8e4b5b_10 e ∧
      e.confirms check_ac889c8e4b5b_10.conduct = .yes ∧ e.refutes check_ac889c8e4b5b_10.conduct = .no) ∧
    (review check_ac889c8e4b5b_10 e = absent check_ac889c8e4b5b_10.mode ↔ eligible check_ac889c8e4b5b_10 e ∧
      e.confirms check_ac889c8e4b5b_10.conduct = .no ∧ e.refutes check_ac889c8e4b5b_10.conduct = .yes) ∧
    (review check_ac889c8e4b5b_10 e = .conflict ↔ eligible check_ac889c8e4b5b_10 e ∧
      e.confirms check_ac889c8e4b5b_10.conduct = .yes ∧ e.refutes check_ac889c8e4b5b_10.conduct = .yes) :=
  outcomes check_ac889c8e4b5b_10 e
example : tests check_ac889c8e4b5b_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第六十四条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_ac889c8e4b5b_64 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_ac889c8e4b5b_64 (e : Evidence) :
    (review check_ac889c8e4b5b_64 e = present check_ac889c8e4b5b_64.mode ↔ eligible check_ac889c8e4b5b_64 e ∧
      e.confirms check_ac889c8e4b5b_64.conduct = .yes ∧ e.refutes check_ac889c8e4b5b_64.conduct = .no) ∧
    (review check_ac889c8e4b5b_64 e = absent check_ac889c8e4b5b_64.mode ↔ eligible check_ac889c8e4b5b_64 e ∧
      e.confirms check_ac889c8e4b5b_64.conduct = .no ∧ e.refutes check_ac889c8e4b5b_64.conduct = .yes) ∧
    (review check_ac889c8e4b5b_64 e = .conflict ↔ eligible check_ac889c8e4b5b_64 e ∧
      e.confirms check_ac889c8e4b5b_64.conduct = .yes ∧ e.refutes check_ac889c8e4b5b_64.conduct = .yes) :=
  outcomes check_ac889c8e4b5b_64 e
example : tests check_ac889c8e4b5b_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
