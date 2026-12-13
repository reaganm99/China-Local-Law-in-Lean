import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第十八条（节选）　市、旗区人民政府实行中小学校、幼儿园建设项目并联审批制度，发展改革、自然资源、住房和城乡建设、财政等部门应当为列入年度建设计划的中小学校、幼儿园建设项目及时办理相关手续。
应为事项正反记录核对
-/
def check_b76a7efce8a9_18 : Rule :=
  ⟨"市、旗区人民政府实行中小学校、幼儿园建设项目并联审批制度，发展改革、自然资源、住房和城乡建设、财政等部门", .duty, "为列入年度建设计划的中小学校、幼儿园建设项目及时办理相关手续"⟩
theorem rule_b76a7efce8a9_18 (e : Evidence) :
    (review check_b76a7efce8a9_18 e = present check_b76a7efce8a9_18.mode ↔ eligible check_b76a7efce8a9_18 e ∧
      e.confirms check_b76a7efce8a9_18.conduct = .yes ∧ e.refutes check_b76a7efce8a9_18.conduct = .no) ∧
    (review check_b76a7efce8a9_18 e = absent check_b76a7efce8a9_18.mode ↔ eligible check_b76a7efce8a9_18 e ∧
      e.confirms check_b76a7efce8a9_18.conduct = .no ∧ e.refutes check_b76a7efce8a9_18.conduct = .yes) ∧
    (review check_b76a7efce8a9_18 e = .conflict ↔ eligible check_b76a7efce8a9_18 e ∧
      e.confirms check_b76a7efce8a9_18.conduct = .yes ∧ e.refutes check_b76a7efce8a9_18.conduct = .yes) :=
  outcomes check_b76a7efce8a9_18 e
example : tests check_b76a7efce8a9_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第六十五条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_9a8ce6c14dde_65 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_9a8ce6c14dde_65 (e : Evidence) :
    (review check_9a8ce6c14dde_65 e = present check_9a8ce6c14dde_65.mode ↔ eligible check_9a8ce6c14dde_65 e ∧
      e.confirms check_9a8ce6c14dde_65.conduct = .yes ∧ e.refutes check_9a8ce6c14dde_65.conduct = .no) ∧
    (review check_9a8ce6c14dde_65 e = absent check_9a8ce6c14dde_65.mode ↔ eligible check_9a8ce6c14dde_65 e ∧
      e.confirms check_9a8ce6c14dde_65.conduct = .no ∧ e.refutes check_9a8ce6c14dde_65.conduct = .yes) ∧
    (review check_9a8ce6c14dde_65 e = .conflict ↔ eligible check_9a8ce6c14dde_65 e ∧
      e.confirms check_9a8ce6c14dde_65.conduct = .yes ∧ e.refutes check_9a8ce6c14dde_65.conduct = .yes) :=
  outcomes check_9a8ce6c14dde_65 e
example : tests check_9a8ce6c14dde_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第三条（节选）　养老服务工作应当以铸牢中华民族共同体意识为工作主线，坚持党委领导、政府主导、社会参与、市场运作、保障基本、适度普惠的原则，建立健全居家社区机构相协调、医养康养相结合的养老服务体系。
应为事项正反记录核对
-/
def check_9f28d338bd12_3 : Rule :=
  ⟨"养老服务工作", .duty, "以铸牢中华民族共同体意识为工作主线，坚持党委领导、政府主导、社会参与、市场运作、保障基本、适度普惠的原则，建立健全居家社区机构相协调、医养康养相结合的养老服务体系"⟩
theorem rule_9f28d338bd12_3 (e : Evidence) :
    (review check_9f28d338bd12_3 e = present check_9f28d338bd12_3.mode ↔ eligible check_9f28d338bd12_3 e ∧
      e.confirms check_9f28d338bd12_3.conduct = .yes ∧ e.refutes check_9f28d338bd12_3.conduct = .no) ∧
    (review check_9f28d338bd12_3 e = absent check_9f28d338bd12_3.mode ↔ eligible check_9f28d338bd12_3 e ∧
      e.confirms check_9f28d338bd12_3.conduct = .no ∧ e.refutes check_9f28d338bd12_3.conduct = .yes) ∧
    (review check_9f28d338bd12_3 e = .conflict ↔ eligible check_9f28d338bd12_3 e ∧
      e.confirms check_9f28d338bd12_3.conduct = .yes ∧ e.refutes check_9f28d338bd12_3.conduct = .yes) :=
  outcomes check_9f28d338bd12_3 e
example : tests check_9f28d338bd12_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十四条（节选）　市、旗区人民政府民政部门应当通过政府购买服务的方式，对长期需要由家属居家照护的失智、失能老年人，安排短期入住养老机构，或者由养老服务组织上门提供临时或者短期照护服务。
应为事项正反记录核对
-/
def check_9f28d338bd12_14 : Rule :=
  ⟨"市、旗区人民政府民政部门", .duty, "通过政府购买服务的方式，对长期需要由家属居家照护的失智、失能老年人，安排短期入住养老机构，或者由养老服务组织上门提供临时或者短期照护服务"⟩
theorem rule_9f28d338bd12_14 (e : Evidence) :
    (review check_9f28d338bd12_14 e = present check_9f28d338bd12_14.mode ↔ eligible check_9f28d338bd12_14 e ∧
      e.confirms check_9f28d338bd12_14.conduct = .yes ∧ e.refutes check_9f28d338bd12_14.conduct = .no) ∧
    (review check_9f28d338bd12_14 e = absent check_9f28d338bd12_14.mode ↔ eligible check_9f28d338bd12_14 e ∧
      e.confirms check_9f28d338bd12_14.conduct = .no ∧ e.refutes check_9f28d338bd12_14.conduct = .yes) ∧
    (review check_9f28d338bd12_14 e = .conflict ↔ eligible check_9f28d338bd12_14 e ∧
      e.confirms check_9f28d338bd12_14.conduct = .yes ∧ e.refutes check_9f28d338bd12_14.conduct = .yes) :=
  outcomes check_9f28d338bd12_14 e
example : tests check_9f28d338bd12_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第十八条（节选）　居家社区养老服务应当以居家老年人的服务需求为导向，坚持自愿选择、就近便利、安全优质、价格合理的原则。
应为事项正反记录核对
-/
def check_9f28d338bd12_18 : Rule :=
  ⟨"居家社区养老服务", .duty, "以居家老年人的服务需求为导向，坚持自愿选择、就近便利、安全优质、价格合理的原则"⟩
theorem rule_9f28d338bd12_18 (e : Evidence) :
    (review check_9f28d338bd12_18 e = present check_9f28d338bd12_18.mode ↔ eligible check_9f28d338bd12_18 e ∧
      e.confirms check_9f28d338bd12_18.conduct = .yes ∧ e.refutes check_9f28d338bd12_18.conduct = .no) ∧
    (review check_9f28d338bd12_18 e = absent check_9f28d338bd12_18.mode ↔ eligible check_9f28d338bd12_18 e ∧
      e.confirms check_9f28d338bd12_18.conduct = .no ∧ e.refutes check_9f28d338bd12_18.conduct = .yes) ∧
    (review check_9f28d338bd12_18 e = .conflict ↔ eligible check_9f28d338bd12_18 e ∧
      e.confirms check_9f28d338bd12_18.conduct = .yes ∧ e.refutes check_9f28d338bd12_18.conduct = .yes) :=
  outcomes check_9f28d338bd12_18 e
example : tests check_9f28d338bd12_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第二十三条（节选）　城市园林绿化工程设计应当继承优秀的传统造园艺术，借鉴国内外先进经验，体现时代精神和地方特色。
应为事项正反记录核对
-/
def check_0e45be31b32d_23 : Rule :=
  ⟨"城市园林绿化工程设计", .duty, "继承优秀的传统造园艺术，借鉴国内外先进经验，体现时代精神和地方特色"⟩
theorem rule_0e45be31b32d_23 (e : Evidence) :
    (review check_0e45be31b32d_23 e = present check_0e45be31b32d_23.mode ↔ eligible check_0e45be31b32d_23 e ∧
      e.confirms check_0e45be31b32d_23.conduct = .yes ∧ e.refutes check_0e45be31b32d_23.conduct = .no) ∧
    (review check_0e45be31b32d_23 e = absent check_0e45be31b32d_23.mode ↔ eligible check_0e45be31b32d_23 e ∧
      e.confirms check_0e45be31b32d_23.conduct = .no ∧ e.refutes check_0e45be31b32d_23.conduct = .yes) ∧
    (review check_0e45be31b32d_23 e = .conflict ↔ eligible check_0e45be31b32d_23 e ∧
      e.confirms check_0e45be31b32d_23.conduct = .yes ∧ e.refutes check_0e45be31b32d_23.conduct = .yes) :=
  outcomes check_0e45be31b32d_23 e
example : tests check_0e45be31b32d_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第十八条（节选）　天然气开发单位委托他人运输、利用、处置工业固体废物的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定运输、利用、处置等全过程的污染防治要求。
应为事项正反记录核对
-/
def check_f22cbfba19cb_18 : Rule :=
  ⟨"天然气开发单位委托他人运输、利用、处置工业固体废物的，", .duty, "对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定运输、利用、处置等全过程的污染防治要求"⟩
theorem rule_f22cbfba19cb_18 (e : Evidence) :
    (review check_f22cbfba19cb_18 e = present check_f22cbfba19cb_18.mode ↔ eligible check_f22cbfba19cb_18 e ∧
      e.confirms check_f22cbfba19cb_18.conduct = .yes ∧ e.refutes check_f22cbfba19cb_18.conduct = .no) ∧
    (review check_f22cbfba19cb_18 e = absent check_f22cbfba19cb_18.mode ↔ eligible check_f22cbfba19cb_18 e ∧
      e.confirms check_f22cbfba19cb_18.conduct = .no ∧ e.refutes check_f22cbfba19cb_18.conduct = .yes) ∧
    (review check_f22cbfba19cb_18 e = .conflict ↔ eligible check_f22cbfba19cb_18 e ∧
      e.confirms check_f22cbfba19cb_18.conduct = .yes ∧ e.refutes check_f22cbfba19cb_18.conduct = .yes) :=
  outcomes check_f22cbfba19cb_18 e
example : tests check_f22cbfba19cb_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第十一条（节选）　市、旗区人民政府应当设立能够满足政务服务事项集中办理需要的政务服务大厅。
应为事项正反记录核对
-/
def check_6e673c210492_11 : Rule :=
  ⟨"市、旗区人民政府", .duty, "设立能够满足政务服务事项集中办理需要的政务服务大厅"⟩
theorem rule_6e673c210492_11 (e : Evidence) :
    (review check_6e673c210492_11 e = present check_6e673c210492_11.mode ↔ eligible check_6e673c210492_11 e ∧
      e.confirms check_6e673c210492_11.conduct = .yes ∧ e.refutes check_6e673c210492_11.conduct = .no) ∧
    (review check_6e673c210492_11 e = absent check_6e673c210492_11.mode ↔ eligible check_6e673c210492_11 e ∧
      e.confirms check_6e673c210492_11.conduct = .no ∧ e.refutes check_6e673c210492_11.conduct = .yes) ∧
    (review check_6e673c210492_11 e = .conflict ↔ eligible check_6e673c210492_11 e ∧
      e.confirms check_6e673c210492_11.conduct = .yes ∧ e.refutes check_6e673c210492_11.conduct = .yes) :=
  outcomes check_6e673c210492_11 e
example : tests check_6e673c210492_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第二十三条（节选）　市、旗区人民政府应当精简涉企经营许可事项，依法采取直接取消审批、审批改为备案、实行告知承诺、优化审批服务等方式，对所有涉企经营许可事项进行分类管理，为企业取得营业执照后开展相关经营活动提供便利。
应为事项正反记录核对
-/
def check_6e673c210492_23 : Rule :=
  ⟨"市、旗区人民政府", .duty, "精简涉企经营许可事项，依法采取直接取消审批、审批改为备案、实行告知承诺、优化审批服务等方式，对所有涉企经营许可事项进行分类管理，为企业取得营业执照后开展相关经营活动提供便利"⟩
theorem rule_6e673c210492_23 (e : Evidence) :
    (review check_6e673c210492_23 e = present check_6e673c210492_23.mode ↔ eligible check_6e673c210492_23 e ∧
      e.confirms check_6e673c210492_23.conduct = .yes ∧ e.refutes check_6e673c210492_23.conduct = .no) ∧
    (review check_6e673c210492_23 e = absent check_6e673c210492_23.mode ↔ eligible check_6e673c210492_23 e ∧
      e.confirms check_6e673c210492_23.conduct = .no ∧ e.refutes check_6e673c210492_23.conduct = .yes) ∧
    (review check_6e673c210492_23 e = .conflict ↔ eligible check_6e673c210492_23 e ∧
      e.confirms check_6e673c210492_23.conduct = .yes ∧ e.refutes check_6e673c210492_23.conduct = .yes) :=
  outcomes check_6e673c210492_23 e
example : tests check_6e673c210492_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十三条（节选）　中介服务机构应当明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开。
应为事项正反记录核对
-/
def check_6e673c210492_33 : Rule :=
  ⟨"中介服务机构", .duty, "明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开"⟩
theorem rule_6e673c210492_33 (e : Evidence) :
    (review check_6e673c210492_33 e = present check_6e673c210492_33.mode ↔ eligible check_6e673c210492_33 e ∧
      e.confirms check_6e673c210492_33.conduct = .yes ∧ e.refutes check_6e673c210492_33.conduct = .no) ∧
    (review check_6e673c210492_33 e = absent check_6e673c210492_33.mode ↔ eligible check_6e673c210492_33 e ∧
      e.confirms check_6e673c210492_33.conduct = .no ∧ e.refutes check_6e673c210492_33.conduct = .yes) ∧
    (review check_6e673c210492_33 e = .conflict ↔ eligible check_6e673c210492_33 e ∧
      e.confirms check_6e673c210492_33.conduct = .yes ∧ e.refutes check_6e673c210492_33.conduct = .yes) :=
  outcomes check_6e673c210492_33 e
example : tests check_6e673c210492_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十二条（节选）　直接从河流、湖泊或者地下取用水资源的单位和个人，应当依法取得取水许可，取水许可实行分级审批。
应为事项正反记录核对
-/
def check_50b22565abb8_22 : Rule :=
  ⟨"直接从河流、湖泊或者地下取用水资源的单位和个人，", .duty, "依法取得取水许可，取水许可实行分级审批"⟩
theorem rule_50b22565abb8_22 (e : Evidence) :
    (review check_50b22565abb8_22 e = present check_50b22565abb8_22.mode ↔ eligible check_50b22565abb8_22 e ∧
      e.confirms check_50b22565abb8_22.conduct = .yes ∧ e.refutes check_50b22565abb8_22.conduct = .no) ∧
    (review check_50b22565abb8_22 e = absent check_50b22565abb8_22.mode ↔ eligible check_50b22565abb8_22 e ∧
      e.confirms check_50b22565abb8_22.conduct = .no ∧ e.refutes check_50b22565abb8_22.conduct = .yes) ∧
    (review check_50b22565abb8_22 e = .conflict ↔ eligible check_50b22565abb8_22 e ∧
      e.confirms check_50b22565abb8_22.conduct = .yes ∧ e.refutes check_50b22565abb8_22.conduct = .yes) :=
  outcomes check_50b22565abb8_22 e
example : tests check_50b22565abb8_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第二十三条（节选）　市、旗区人民政府自然资源、住房和城乡建设、水行政、交通运输、城市管理综合执法等部门，应当依法履职，在建设用地规划、土地出让、建设项目方案设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节，加强对海绵城市建设的监督管理。
应为事项正反记录核对
-/
def check_3c3d3079b2da_23 : Rule :=
  ⟨"市、旗区人民政府自然资源、住房和城乡建设、水行政、交通运输、城市管理综合执法等部门，", .duty, "依法履职，在建设用地规划、土地出让、建设项目方案设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节，加强对海绵城市建设的监督管理"⟩
theorem rule_3c3d3079b2da_23 (e : Evidence) :
    (review check_3c3d3079b2da_23 e = present check_3c3d3079b2da_23.mode ↔ eligible check_3c3d3079b2da_23 e ∧
      e.confirms check_3c3d3079b2da_23.conduct = .yes ∧ e.refutes check_3c3d3079b2da_23.conduct = .no) ∧
    (review check_3c3d3079b2da_23 e = absent check_3c3d3079b2da_23.mode ↔ eligible check_3c3d3079b2da_23 e ∧
      e.confirms check_3c3d3079b2da_23.conduct = .no ∧ e.refutes check_3c3d3079b2da_23.conduct = .yes) ∧
    (review check_3c3d3079b2da_23 e = .conflict ↔ eligible check_3c3d3079b2da_23 e ∧
      e.confirms check_3c3d3079b2da_23.conduct = .yes ∧ e.refutes check_3c3d3079b2da_23.conduct = .yes) :=
  outcomes check_3c3d3079b2da_23 e
example : tests check_3c3d3079b2da_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第十一条（节选）　受委托单位不得转包、分包或者变相转包、分包电梯安装、改造、修理业务。
禁止事项正反记录核对
-/
def check_7071c553e9c2_11 : Rule :=
  ⟨"受委托单位", .ban, "转包、分包或者变相转包、分包电梯安装、改造、修理业务"⟩
theorem rule_7071c553e9c2_11 (e : Evidence) :
    (review check_7071c553e9c2_11 e = present check_7071c553e9c2_11.mode ↔ eligible check_7071c553e9c2_11 e ∧
      e.confirms check_7071c553e9c2_11.conduct = .yes ∧ e.refutes check_7071c553e9c2_11.conduct = .no) ∧
    (review check_7071c553e9c2_11 e = absent check_7071c553e9c2_11.mode ↔ eligible check_7071c553e9c2_11 e ∧
      e.confirms check_7071c553e9c2_11.conduct = .no ∧ e.refutes check_7071c553e9c2_11.conduct = .yes) ∧
    (review check_7071c553e9c2_11 e = .conflict ↔ eligible check_7071c553e9c2_11 e ∧
      e.confirms check_7071c553e9c2_11.conduct = .yes ∧ e.refutes check_7071c553e9c2_11.conduct = .yes) :=
  outcomes check_7071c553e9c2_11 e
example : tests check_7071c553e9c2_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
