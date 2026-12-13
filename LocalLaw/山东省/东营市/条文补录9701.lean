import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第五条（节选）　市场主体应当遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，共同营造健康有序的营商环境。
应为事项正反记录核对
-/
def check_23826127f011_5 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，共同营造健康有序的营商环境"⟩
theorem rule_23826127f011_5 (e : Evidence) :
    (review check_23826127f011_5 e = present check_23826127f011_5.mode ↔ eligible check_23826127f011_5 e ∧
      e.confirms check_23826127f011_5.conduct = .yes ∧ e.refutes check_23826127f011_5.conduct = .no) ∧
    (review check_23826127f011_5 e = absent check_23826127f011_5.mode ↔ eligible check_23826127f011_5 e ∧
      e.confirms check_23826127f011_5.conduct = .no ∧ e.refutes check_23826127f011_5.conduct = .yes) ∧
    (review check_23826127f011_5 e = .conflict ↔ eligible check_23826127f011_5 e ∧
      e.confirms check_23826127f011_5.conduct = .yes ∧ e.refutes check_23826127f011_5.conduct = .yes) :=
  outcomes check_23826127f011_5 e
example : tests check_23826127f011_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第五十二条（节选）　地方性法规被修改的，经省人民代表大会常务委员会批准后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_797c8ad1598d_52 : Rule :=
  ⟨"地方性法规被修改的，经省人民代表大会常务委员会批准后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_797c8ad1598d_52 (e : Evidence) :
    (review check_797c8ad1598d_52 e = present check_797c8ad1598d_52.mode ↔ eligible check_797c8ad1598d_52 e ∧
      e.confirms check_797c8ad1598d_52.conduct = .yes ∧ e.refutes check_797c8ad1598d_52.conduct = .no) ∧
    (review check_797c8ad1598d_52 e = absent check_797c8ad1598d_52.mode ↔ eligible check_797c8ad1598d_52 e ∧
      e.confirms check_797c8ad1598d_52.conduct = .no ∧ e.refutes check_797c8ad1598d_52.conduct = .yes) ∧
    (review check_797c8ad1598d_52 e = .conflict ↔ eligible check_797c8ad1598d_52 e ∧
      e.confirms check_797c8ad1598d_52.conduct = .yes ∧ e.refutes check_797c8ad1598d_52.conduct = .yes) :=
  outcomes check_797c8ad1598d_52 e
example : tests check_797c8ad1598d_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十一条（节选）　城市总体规划在报省人民政府审查前，应当经市人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
应为事项正反记录核对
-/
def check_4a91a1a6dd0d_11 : Rule :=
  ⟨"城市总体规划在报省人民政府审查前，", .duty, "经市人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_4a91a1a6dd0d_11 (e : Evidence) :
    (review check_4a91a1a6dd0d_11 e = present check_4a91a1a6dd0d_11.mode ↔ eligible check_4a91a1a6dd0d_11 e ∧
      e.confirms check_4a91a1a6dd0d_11.conduct = .yes ∧ e.refutes check_4a91a1a6dd0d_11.conduct = .no) ∧
    (review check_4a91a1a6dd0d_11 e = absent check_4a91a1a6dd0d_11.mode ↔ eligible check_4a91a1a6dd0d_11 e ∧
      e.confirms check_4a91a1a6dd0d_11.conduct = .no ∧ e.refutes check_4a91a1a6dd0d_11.conduct = .yes) ∧
    (review check_4a91a1a6dd0d_11 e = .conflict ↔ eligible check_4a91a1a6dd0d_11 e ∧
      e.confirms check_4a91a1a6dd0d_11.conduct = .yes ∧ e.refutes check_4a91a1a6dd0d_11.conduct = .yes) :=
  outcomes check_4a91a1a6dd0d_11 e
example : tests check_4a91a1a6dd0d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第四十四条（节选）　二次供水设施的运行、维护费用计入城市供水运营成本，通过城市供水价格统一弥补，任何单位不得在城市供水价格外加收任何费用。
禁止事项正反记录核对
-/
def check_b2664fadfd5f_44 : Rule :=
  ⟨"二次供水设施的运行、维护费用计入城市供水运营成本，通过城市供水价格统一弥补，任何单位", .ban, "在城市供水价格外加收任何费用"⟩
theorem rule_b2664fadfd5f_44 (e : Evidence) :
    (review check_b2664fadfd5f_44 e = present check_b2664fadfd5f_44.mode ↔ eligible check_b2664fadfd5f_44 e ∧
      e.confirms check_b2664fadfd5f_44.conduct = .yes ∧ e.refutes check_b2664fadfd5f_44.conduct = .no) ∧
    (review check_b2664fadfd5f_44 e = absent check_b2664fadfd5f_44.mode ↔ eligible check_b2664fadfd5f_44 e ∧
      e.confirms check_b2664fadfd5f_44.conduct = .no ∧ e.refutes check_b2664fadfd5f_44.conduct = .yes) ∧
    (review check_b2664fadfd5f_44 e = .conflict ↔ eligible check_b2664fadfd5f_44 e ∧
      e.confirms check_b2664fadfd5f_44.conduct = .yes ∧ e.refutes check_b2664fadfd5f_44.conduct = .yes) :=
  outcomes check_b2664fadfd5f_44 e
example : tests check_b2664fadfd5f_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，落实污染物总量控制和区域联防联控制度。
应为事项正反记录核对
-/
def check_68710c08cc61_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，落实污染物总量控制和区域联防联控制度"⟩
theorem rule_68710c08cc61_3 (e : Evidence) :
    (review check_68710c08cc61_3 e = present check_68710c08cc61_3.mode ↔ eligible check_68710c08cc61_3 e ∧
      e.confirms check_68710c08cc61_3.conduct = .yes ∧ e.refutes check_68710c08cc61_3.conduct = .no) ∧
    (review check_68710c08cc61_3 e = absent check_68710c08cc61_3.mode ↔ eligible check_68710c08cc61_3 e ∧
      e.confirms check_68710c08cc61_3.conduct = .no ∧ e.refutes check_68710c08cc61_3.conduct = .yes) ∧
    (review check_68710c08cc61_3 e = .conflict ↔ eligible check_68710c08cc61_3 e ∧
      e.confirms check_68710c08cc61_3.conduct = .yes ∧ e.refutes check_68710c08cc61_3.conduct = .yes) :=
  outcomes check_68710c08cc61_3 e
example : tests check_68710c08cc61_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十一条（节选）　生态环境主管部门应当定期对相关企业泄漏检测与修复情况进行检查。
应为事项正反记录核对
-/
def check_68710c08cc61_21 : Rule :=
  ⟨"生态环境主管部门", .duty, "定期对相关企业泄漏检测与修复情况进行检查"⟩
theorem rule_68710c08cc61_21 (e : Evidence) :
    (review check_68710c08cc61_21 e = present check_68710c08cc61_21.mode ↔ eligible check_68710c08cc61_21 e ∧
      e.confirms check_68710c08cc61_21.conduct = .yes ∧ e.refutes check_68710c08cc61_21.conduct = .no) ∧
    (review check_68710c08cc61_21 e = absent check_68710c08cc61_21.mode ↔ eligible check_68710c08cc61_21 e ∧
      e.confirms check_68710c08cc61_21.conduct = .no ∧ e.refutes check_68710c08cc61_21.conduct = .yes) ∧
    (review check_68710c08cc61_21 e = .conflict ↔ eligible check_68710c08cc61_21 e ∧
      e.confirms check_68710c08cc61_21.conduct = .yes ∧ e.refutes check_68710c08cc61_21.conduct = .yes) :=
  outcomes check_68710c08cc61_21 e
example : tests check_68710c08cc61_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十八条（节选）　海洋开发建设单位、施工单位应当向为其服务的船舶提供载运货物和人员的清单。
应为事项正反记录核对
-/
def check_2e3bed6c48d0_38 : Rule :=
  ⟨"海洋开发建设单位、施工单位", .duty, "向为其服务的船舶提供载运货物和人员的清单"⟩
theorem rule_2e3bed6c48d0_38 (e : Evidence) :
    (review check_2e3bed6c48d0_38 e = present check_2e3bed6c48d0_38.mode ↔ eligible check_2e3bed6c48d0_38 e ∧
      e.confirms check_2e3bed6c48d0_38.conduct = .yes ∧ e.refutes check_2e3bed6c48d0_38.conduct = .no) ∧
    (review check_2e3bed6c48d0_38 e = absent check_2e3bed6c48d0_38.mode ↔ eligible check_2e3bed6c48d0_38 e ∧
      e.confirms check_2e3bed6c48d0_38.conduct = .no ∧ e.refutes check_2e3bed6c48d0_38.conduct = .yes) ∧
    (review check_2e3bed6c48d0_38 e = .conflict ↔ eligible check_2e3bed6c48d0_38 e ∧
      e.confirms check_2e3bed6c48d0_38.conduct = .yes ∧ e.refutes check_2e3bed6c48d0_38.conduct = .yes) :=
  outcomes check_2e3bed6c48d0_38 e
example : tests check_2e3bed6c48d0_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十八条（节选）　围填海活动应当执行法律、法规和国家有关规定。
应为事项正反记录核对
-/
def check_1613ce2759a8_18 : Rule :=
  ⟨"围填海活动", .duty, "执行法律、法规和国家有关规定"⟩
theorem rule_1613ce2759a8_18 (e : Evidence) :
    (review check_1613ce2759a8_18 e = present check_1613ce2759a8_18.mode ↔ eligible check_1613ce2759a8_18 e ∧
      e.confirms check_1613ce2759a8_18.conduct = .yes ∧ e.refutes check_1613ce2759a8_18.conduct = .no) ∧
    (review check_1613ce2759a8_18 e = absent check_1613ce2759a8_18.mode ↔ eligible check_1613ce2759a8_18 e ∧
      e.confirms check_1613ce2759a8_18.conduct = .no ∧ e.refutes check_1613ce2759a8_18.conduct = .yes) ∧
    (review check_1613ce2759a8_18 e = .conflict ↔ eligible check_1613ce2759a8_18 e ∧
      e.confirms check_1613ce2759a8_18.conduct = .yes ∧ e.refutes check_1613ce2759a8_18.conduct = .yes) :=
  outcomes check_1613ce2759a8_18 e
example : tests check_1613ce2759a8_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十条（节选）　机关、事业单位、国有企业内部办公场所应当限制使用一次性杯具。
应为事项正反记录核对
-/
def check_6c99f1471f73_10 : Rule :=
  ⟨"机关、事业单位、国有企业内部办公场所", .duty, "限制使用一次性杯具"⟩
theorem rule_6c99f1471f73_10 (e : Evidence) :
    (review check_6c99f1471f73_10 e = present check_6c99f1471f73_10.mode ↔ eligible check_6c99f1471f73_10 e ∧
      e.confirms check_6c99f1471f73_10.conduct = .yes ∧ e.refutes check_6c99f1471f73_10.conduct = .no) ∧
    (review check_6c99f1471f73_10 e = absent check_6c99f1471f73_10.mode ↔ eligible check_6c99f1471f73_10 e ∧
      e.confirms check_6c99f1471f73_10.conduct = .no ∧ e.refutes check_6c99f1471f73_10.conduct = .yes) ∧
    (review check_6c99f1471f73_10 e = .conflict ↔ eligible check_6c99f1471f73_10 e ∧
      e.confirms check_6c99f1471f73_10.conduct = .yes ∧ e.refutes check_6c99f1471f73_10.conduct = .yes) :=
  outcomes check_6c99f1471f73_10 e
example : tests check_6c99f1471f73_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十八条（节选）　环境卫生、物业服务、快递、包装、再生资源回收利用、商业零售、旅游、餐饮、住宿等行业协会，应当通过行业自律规范引导、督促会员单位参与生活垃圾源头减量和分类活动，加强宣传培训。
应为事项正反记录核对
-/
def check_6c99f1471f73_28 : Rule :=
  ⟨"环境卫生、物业服务、快递、包装、再生资源回收利用、商业零售、旅游、餐饮、住宿等行业协会，", .duty, "通过行业自律规范引导、督促会员单位参与生活垃圾源头减量和分类活动，加强宣传培训"⟩
theorem rule_6c99f1471f73_28 (e : Evidence) :
    (review check_6c99f1471f73_28 e = present check_6c99f1471f73_28.mode ↔ eligible check_6c99f1471f73_28 e ∧
      e.confirms check_6c99f1471f73_28.conduct = .yes ∧ e.refutes check_6c99f1471f73_28.conduct = .no) ∧
    (review check_6c99f1471f73_28 e = absent check_6c99f1471f73_28.mode ↔ eligible check_6c99f1471f73_28 e ∧
      e.confirms check_6c99f1471f73_28.conduct = .no ∧ e.refutes check_6c99f1471f73_28.conduct = .yes) ∧
    (review check_6c99f1471f73_28 e = .conflict ↔ eligible check_6c99f1471f73_28 e ∧
      e.confirms check_6c99f1471f73_28.conduct = .yes ∧ e.refutes check_6c99f1471f73_28.conduct = .yes) :=
  outcomes check_6c99f1471f73_28 e
example : tests check_6c99f1471f73_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三条（节选）　黄河三角洲生态保护与修复工作应当坚持统筹规划、科学布局，保护优先、系统治理，合理利用、损害担责的原则。
应为事项正反记录核对
-/
def check_5658314f30bb_3 : Rule :=
  ⟨"黄河三角洲生态保护与修复工作", .duty, "坚持统筹规划、科学布局，保护优先、系统治理，合理利用、损害担责的原则"⟩
theorem rule_5658314f30bb_3 (e : Evidence) :
    (review check_5658314f30bb_3 e = present check_5658314f30bb_3.mode ↔ eligible check_5658314f30bb_3 e ∧
      e.confirms check_5658314f30bb_3.conduct = .yes ∧ e.refutes check_5658314f30bb_3.conduct = .no) ∧
    (review check_5658314f30bb_3 e = absent check_5658314f30bb_3.mode ↔ eligible check_5658314f30bb_3 e ∧
      e.confirms check_5658314f30bb_3.conduct = .no ∧ e.refutes check_5658314f30bb_3.conduct = .yes) ∧
    (review check_5658314f30bb_3 e = .conflict ↔ eligible check_5658314f30bb_3 e ∧
      e.confirms check_5658314f30bb_3.conduct = .yes ∧ e.refutes check_5658314f30bb_3.conduct = .yes) :=
  outcomes check_5658314f30bb_3 e
example : tests check_5658314f30bb_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
