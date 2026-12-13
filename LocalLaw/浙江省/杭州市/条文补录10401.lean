import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第十九条（节选）　市人民政府积极发展绿色会展，推广应用各种节能降耗的器材设备，推行绿色采购，选用绿色原材料和绿色包装物，推动会展场馆在设计、建设、使用等方面应用低碳环保技术。
工作措施与目标分列核对
-/
def check_4334ea68a10f_19 : Rule :=
  ⟨"市人民政府积极", ["发展"], "绿色会展，推广应用各种节能降耗的器材设备，推行绿色采购，选用绿色原材料和绿色包装物，推动会展场馆在设计、建设、使用等方面应用低碳环保技术"⟩
theorem rule_4334ea68a10f_19 (e : Evidence) (f : String → Fact) :
    ((review check_4334ea68a10f_19 e).1 = .recorded ↔
      check_4334ea68a10f_19.verbs ≠ [] ∧ e.scope check_4334ea68a10f_19.context = .yes ∧
      e.sameSubject check_4334ea68a10f_19.subject = .yes ∧
      ∀ v ∈ check_4334ea68a10f_19.verbs, e.measure v check_4334ea68a10f_19.subject = .yes) ∧
    review check_4334ea68a10f_19 {e with outcome := f} = ((review check_4334ea68a10f_19 e).1, f check_4334ea68a10f_19.subject) :=
  ⟨recorded_iff check_4334ea68a10f_19 e, outcome_independent check_4334ea68a10f_19 e f⟩
example : tests check_4334ea68a10f_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第四十三条（节选）　区、县（市）人民政府应当统筹安排建设用地指标，优先保障因历史文化名镇、名村保护规划以及历史风貌区保护规划实施需要进行的农村住宅建设。
工作措施与目标分列核对
-/
def check_f480ea87c881_43 : Rule :=
  ⟨"区、县（市）人民政府应当", ["统筹"], "安排建设用地指标，优先保障因历史文化名镇、名村保护规划以及历史风貌区保护规划实施需要进行的农村住宅建设"⟩
theorem rule_f480ea87c881_43 (e : Evidence) (f : String → Fact) :
    ((review check_f480ea87c881_43 e).1 = .recorded ↔
      check_f480ea87c881_43.verbs ≠ [] ∧ e.scope check_f480ea87c881_43.context = .yes ∧
      e.sameSubject check_f480ea87c881_43.subject = .yes ∧
      ∀ v ∈ check_f480ea87c881_43.verbs, e.measure v check_f480ea87c881_43.subject = .yes) ∧
    review check_f480ea87c881_43 {e with outcome := f} = ((review check_f480ea87c881_43 e).1, f check_f480ea87c881_43.subject) :=
  ⟨recorded_iff check_f480ea87c881_43 e, outcome_independent check_f480ea87c881_43 e f⟩
example : tests check_f480ea87c881_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十六条（节选）　市、县（市）人民政府应当建立土地储备制度，有效调控土地市场。
工作措施与目标分列核对
-/
def check_05bb26118c4f_16 : Rule :=
  ⟨"市、县（市）人民政府应当", ["建立"], "土地储备制度，有效调控土地市场"⟩
theorem rule_05bb26118c4f_16 (e : Evidence) (f : String → Fact) :
    ((review check_05bb26118c4f_16 e).1 = .recorded ↔
      check_05bb26118c4f_16.verbs ≠ [] ∧ e.scope check_05bb26118c4f_16.context = .yes ∧
      e.sameSubject check_05bb26118c4f_16.subject = .yes ∧
      ∀ v ∈ check_05bb26118c4f_16.verbs, e.measure v check_05bb26118c4f_16.subject = .yes) ∧
    review check_05bb26118c4f_16 {e with outcome := f} = ((review check_05bb26118c4f_16 e).1, f check_05bb26118c4f_16.subject) :=
  ⟨recorded_iff check_05bb26118c4f_16 e, outcome_independent check_05bb26118c4f_16 e f⟩
example : tests check_05bb26118c4f_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十三条（节选）　市、县（市）人民政府应当制定优惠措施，鼓励农村村民建造多层公寓。
工作措施与目标分列核对
-/
def check_05bb26118c4f_23 : Rule :=
  ⟨"市、县（市）人民政府应当", ["制定"], "优惠措施，鼓励农村村民建造多层公寓"⟩
theorem rule_05bb26118c4f_23 (e : Evidence) (f : String → Fact) :
    ((review check_05bb26118c4f_23 e).1 = .recorded ↔
      check_05bb26118c4f_23.verbs ≠ [] ∧ e.scope check_05bb26118c4f_23.context = .yes ∧
      e.sameSubject check_05bb26118c4f_23.subject = .yes ∧
      ∀ v ∈ check_05bb26118c4f_23.verbs, e.measure v check_05bb26118c4f_23.subject = .yes) ∧
    review check_05bb26118c4f_23 {e with outcome := f} = ((review check_05bb26118c4f_23 e).1, f check_05bb26118c4f_23.subject) :=
  ⟨recorded_iff check_05bb26118c4f_23 e, outcome_independent check_05bb26118c4f_23 e f⟩
example : tests check_05bb26118c4f_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三条（节选）　本市实施城市国际化战略。
工作措施与目标分列核对
-/
def check_b7fbb9fe4361_3 : Rule :=
  ⟨"本市", ["实施"], "城市国际化战略"⟩
theorem rule_b7fbb9fe4361_3 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_3 e).1 = .recorded ↔
      check_b7fbb9fe4361_3.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_3.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_3.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_3.verbs, e.measure v check_b7fbb9fe4361_3.subject = .yes) ∧
    review check_b7fbb9fe4361_3 {e with outcome := f} = ((review check_b7fbb9fe4361_3 e).1, f check_b7fbb9fe4361_3.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_3 e, outcome_independent check_b7fbb9fe4361_3 e f⟩
example : tests check_b7fbb9fe4361_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第十九条（节选）　鼓励金融创新，支持利用互联网、大数据、云计算、区块链、人工智能等技术，推动金融与生态、文化、科技的融合，服务实体经济。
工作措施与目标分列核对
-/
def check_b7fbb9fe4361_19 : Rule :=
  ⟨"", ["鼓励"], "金融创新，支持利用互联网、大数据、云计算、区块链、人工智能等技术，推动金融与生态、文化、科技的融合，服务实体经济"⟩
theorem rule_b7fbb9fe4361_19 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_19 e).1 = .recorded ↔
      check_b7fbb9fe4361_19.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_19.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_19.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_19.verbs, e.measure v check_b7fbb9fe4361_19.subject = .yes) ∧
    review check_b7fbb9fe4361_19 {e with outcome := f} = ((review check_b7fbb9fe4361_19 e).1, f check_b7fbb9fe4361_19.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_19 e, outcome_independent check_b7fbb9fe4361_19 e f⟩
example : tests check_b7fbb9fe4361_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第二十三条（节选）　鼓励本地企业开展国际科技合作和成果交流，鼓励境外企业、高校和科研机构与本地企业、高校和科研机构合作设立前沿科学研究和创新服务机构。
工作措施与目标分列核对
-/
def check_b7fbb9fe4361_23 : Rule :=
  ⟨"", ["鼓励"], "本地企业开展国际科技合作和成果交流，鼓励境外企业、高校和科研机构与本地企业、高校和科研机构合作设立前沿科学研究和创新服务机构"⟩
theorem rule_b7fbb9fe4361_23 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_23 e).1 = .recorded ↔
      check_b7fbb9fe4361_23.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_23.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_23.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_23.verbs, e.measure v check_b7fbb9fe4361_23.subject = .yes) ∧
    review check_b7fbb9fe4361_23 {e with outcome := f} = ((review check_b7fbb9fe4361_23 e).1, f check_b7fbb9fe4361_23.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_23 e, outcome_independent check_b7fbb9fe4361_23 e f⟩
example : tests check_b7fbb9fe4361_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第二十七条（节选）　各级人民政府统筹本行政区域的学前教育经费保障工作，将学前教育纳入公共财政为支撑的保障范围，建立政府主导、区县（市）为主、乡（镇）分担、社会参与、家庭缴费的学前教育经费保障机制，加大各级财政投入，提高保障水平。
工作措施与目标分列核对
-/
def check_6414920be96c_27 : Rule :=
  ⟨"各级人民政府", ["统筹"], "本行政区域的学前教育经费保障工作，将学前教育纳入公共财政为支撑的保障范围，建立政府主导、区县（市）为主、乡（镇）分担、社会参与、家庭缴费的学前教育经费保障机制，加大各级财政投入，提高保障水平"⟩
theorem rule_6414920be96c_27 (e : Evidence) (f : String → Fact) :
    ((review check_6414920be96c_27 e).1 = .recorded ↔
      check_6414920be96c_27.verbs ≠ [] ∧ e.scope check_6414920be96c_27.context = .yes ∧
      e.sameSubject check_6414920be96c_27.subject = .yes ∧
      ∀ v ∈ check_6414920be96c_27.verbs, e.measure v check_6414920be96c_27.subject = .yes) ∧
    review check_6414920be96c_27 {e with outcome := f} = ((review check_6414920be96c_27 e).1, f check_6414920be96c_27.subject) :=
  ⟨recorded_iff check_6414920be96c_27 e, outcome_independent check_6414920be96c_27 e f⟩
example : tests check_6414920be96c_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第九条（节选）　鼓励社会资本参与投资建设上述配套设施。
工作措施与目标分列核对
-/
def check_19a52761a995_9 : Rule :=
  ⟨"", ["鼓励"], "社会资本参与投资建设上述配套设施"⟩
theorem rule_19a52761a995_9 (e : Evidence) (f : String → Fact) :
    ((review check_19a52761a995_9 e).1 = .recorded ↔
      check_19a52761a995_9.verbs ≠ [] ∧ e.scope check_19a52761a995_9.context = .yes ∧
      e.sameSubject check_19a52761a995_9.subject = .yes ∧
      ∀ v ∈ check_19a52761a995_9.verbs, e.measure v check_19a52761a995_9.subject = .yes) ∧
    review check_19a52761a995_9 {e with outcome := f} = ((review check_19a52761a995_9 e).1, f check_19a52761a995_9.subject) :=
  ⟨recorded_iff check_19a52761a995_9 e, outcome_independent check_19a52761a995_9 e f⟩
example : tests check_19a52761a995_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十条（节选）　支持动漫、游戏、数字音乐、数字影视、网络文学、数字艺术、数字藏品等数字产品贸易发展，鼓励市场主体推进品牌国际化建设，创新发展数字内容加工等业务。
工作措施与目标分列核对
-/
def check_eb661f87f076_10 : Rule :=
  ⟨"", ["支持"], "动漫、游戏、数字音乐、数字影视、网络文学、数字艺术、数字藏品等数字产品贸易发展，鼓励市场主体推进品牌国际化建设，创新发展数字内容加工等业务"⟩
theorem rule_eb661f87f076_10 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_10 e).1 = .recorded ↔
      check_eb661f87f076_10.verbs ≠ [] ∧ e.scope check_eb661f87f076_10.context = .yes ∧
      e.sameSubject check_eb661f87f076_10.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_10.verbs, e.measure v check_eb661f87f076_10.subject = .yes) ∧
    review check_eb661f87f076_10 {e with outcome := f} = ((review check_eb661f87f076_10 e).1, f check_eb661f87f076_10.subject) :=
  ⟨recorded_iff check_eb661f87f076_10 e, outcome_independent check_eb661f87f076_10 e f⟩
example : tests check_eb661f87f076_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第十五条（节选）　引导中小微数字贸易市场主体专业化、精细化、特色化、创新型发展，支持融入、服务国家和省发展战略，推动聚焦主业加快转型升级，提升创新能力和发展水平。
工作措施与目标分列核对
-/
def check_eb661f87f076_15 : Rule :=
  ⟨"", ["引导"], "中小微数字贸易市场主体专业化、精细化、特色化、创新型发展，支持融入、服务国家和省发展战略，推动聚焦主业加快转型升级，提升创新能力和发展水平"⟩
theorem rule_eb661f87f076_15 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_15 e).1 = .recorded ↔
      check_eb661f87f076_15.verbs ≠ [] ∧ e.scope check_eb661f87f076_15.context = .yes ∧
      e.sameSubject check_eb661f87f076_15.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_15.verbs, e.measure v check_eb661f87f076_15.subject = .yes) ∧
    review check_eb661f87f076_15 {e with outcome := f} = ((review check_eb661f87f076_15 e).1, f check_eb661f87f076_15.subject) :=
  ⟨recorded_iff check_eb661f87f076_15 e, outcome_independent check_eb661f87f076_15 e f⟩
example : tests check_eb661f87f076_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第二十条（节选）　支持建设数字化采购、数字化展示与成交、数字交付、数字支付与结算、数字化监管等公共服务平台，鼓励公共服务平台向数字贸易市场主体提供政策研究、产业规划、信息共享、人才培养、贸易促进、知识产权、品牌推广等公共服务。
工作措施与目标分列核对
-/
def check_eb661f87f076_20 : Rule :=
  ⟨"", ["支持"], "建设数字化采购、数字化展示与成交、数字交付、数字支付与结算、数字化监管等公共服务平台，鼓励公共服务平台向数字贸易市场主体提供政策研究、产业规划、信息共享、人才培养、贸易促进、知识产权、品牌推广等公共服务"⟩
theorem rule_eb661f87f076_20 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_20 e).1 = .recorded ↔
      check_eb661f87f076_20.verbs ≠ [] ∧ e.scope check_eb661f87f076_20.context = .yes ∧
      e.sameSubject check_eb661f87f076_20.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_20.verbs, e.measure v check_eb661f87f076_20.subject = .yes) ∧
    review check_eb661f87f076_20 {e with outcome := f} = ((review check_eb661f87f076_20 e).1, f check_eb661f87f076_20.subject) :=
  ⟨recorded_iff check_eb661f87f076_20 e, outcome_independent check_eb661f87f076_20 e f⟩
example : tests check_eb661f87f076_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当持续推动政务环境优化，健全政府数据治理制度，完善公共数据授权运营机制，依法推进公共数据开放。
工作措施与目标分列核对
-/
def check_eb661f87f076_25 : Rule :=
  ⟨"市和区、县（市）人民政府应当持续", ["推动"], "政务环境优化，健全政府数据治理制度，完善公共数据授权运营机制，依法推进公共数据开放"⟩
theorem rule_eb661f87f076_25 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_25 e).1 = .recorded ↔
      check_eb661f87f076_25.verbs ≠ [] ∧ e.scope check_eb661f87f076_25.context = .yes ∧
      e.sameSubject check_eb661f87f076_25.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_25.verbs, e.measure v check_eb661f87f076_25.subject = .yes) ∧
    review check_eb661f87f076_25 {e with outcome := f} = ((review check_eb661f87f076_25 e).1, f check_eb661f87f076_25.subject) :=
  ⟨recorded_iff check_eb661f87f076_25 e, outcome_independent check_eb661f87f076_25 e f⟩
example : tests check_eb661f87f076_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第二十七条（节选）　支持数据流通交易技术创新，鼓励市场主体、高等院校、科研机构、行业组织等建立产学研用创新平台，开展核心技术攻关和成果转化，培育安全可信的技术生态。
工作措施与目标分列核对
-/
def check_920313a43a78_27 : Rule :=
  ⟨"", ["支持"], "数据流通交易技术创新，鼓励市场主体、高等院校、科研机构、行业组织等建立产学研用创新平台，开展核心技术攻关和成果转化，培育安全可信的技术生态"⟩
theorem rule_920313a43a78_27 (e : Evidence) (f : String → Fact) :
    ((review check_920313a43a78_27 e).1 = .recorded ↔
      check_920313a43a78_27.verbs ≠ [] ∧ e.scope check_920313a43a78_27.context = .yes ∧
      e.sameSubject check_920313a43a78_27.subject = .yes ∧
      ∀ v ∈ check_920313a43a78_27.verbs, e.measure v check_920313a43a78_27.subject = .yes) ∧
    review check_920313a43a78_27 {e with outcome := f} = ((review check_920313a43a78_27 e).1, f check_920313a43a78_27.subject) :=
  ⟨recorded_iff check_920313a43a78_27 e, outcome_independent check_920313a43a78_27 e f⟩
example : tests check_920313a43a78_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文节选
第三条（节选）　鼓励国（境）内外团体和个人以捐助等各种形式支持杭州文物保护事业。
工作措施与目标分列核对
-/
def check_a32a112b6f94_3 : Rule :=
  ⟨"", ["鼓励"], "国（境）内外团体和个人以捐助等各种形式支持杭州文物保护事业"⟩
theorem rule_a32a112b6f94_3 (e : Evidence) (f : String → Fact) :
    ((review check_a32a112b6f94_3 e).1 = .recorded ↔
      check_a32a112b6f94_3.verbs ≠ [] ∧ e.scope check_a32a112b6f94_3.context = .yes ∧
      e.sameSubject check_a32a112b6f94_3.subject = .yes ∧
      ∀ v ∈ check_a32a112b6f94_3.verbs, e.measure v check_a32a112b6f94_3.subject = .yes) ∧
    review check_a32a112b6f94_3 {e with outcome := f} = ((review check_a32a112b6f94_3 e).1, f check_a32a112b6f94_3.subject) :=
  ⟨recorded_iff check_a32a112b6f94_3 e, outcome_independent check_a32a112b6f94_3 e f⟩
example : tests check_a32a112b6f94_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十条（节选）　市和区、县（市）人民政府应当加快社会征信体系建设，推进各类信用信息平台对接，利用互联网积累的信用数据，为市场监管、社会管理和公共服务提供支撑。
工作措施与目标分列核对
-/
def check_f7d7a0ce10e0_40 : Rule :=
  ⟨"市和区、县（市）人民政府应当", ["加快"], "社会征信体系建设，推进各类信用信息平台对接，利用互联网积累的信用数据，为市场监管、社会管理和公共服务提供支撑"⟩
theorem rule_f7d7a0ce10e0_40 (e : Evidence) (f : String → Fact) :
    ((review check_f7d7a0ce10e0_40 e).1 = .recorded ↔
      check_f7d7a0ce10e0_40.verbs ≠ [] ∧ e.scope check_f7d7a0ce10e0_40.context = .yes ∧
      e.sameSubject check_f7d7a0ce10e0_40.subject = .yes ∧
      ∀ v ∈ check_f7d7a0ce10e0_40.verbs, e.measure v check_f7d7a0ce10e0_40.subject = .yes) ∧
    review check_f7d7a0ce10e0_40 {e with outcome := f} = ((review check_f7d7a0ce10e0_40 e).1, f check_f7d7a0ce10e0_40.subject) :=
  ⟨recorded_iff check_f7d7a0ce10e0_40 e, outcome_independent check_f7d7a0ce10e0_40 e f⟩
example : tests check_f7d7a0ce10e0_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第七条（节选）　市和区、县（市）林业主管部门组织设立湿地保护专家委员会。
工作措施与目标分列核对
-/
def check_c2bb5514f5c1_7 : Rule :=
  ⟨"市和区、县（市）林业主管部门", ["组织"], "设立湿地保护专家委员会"⟩
theorem rule_c2bb5514f5c1_7 (e : Evidence) (f : String → Fact) :
    ((review check_c2bb5514f5c1_7 e).1 = .recorded ↔
      check_c2bb5514f5c1_7.verbs ≠ [] ∧ e.scope check_c2bb5514f5c1_7.context = .yes ∧
      e.sameSubject check_c2bb5514f5c1_7.subject = .yes ∧
      ∀ v ∈ check_c2bb5514f5c1_7.verbs, e.measure v check_c2bb5514f5c1_7.subject = .yes) ∧
    review check_c2bb5514f5c1_7 {e with outcome := f} = ((review check_c2bb5514f5c1_7 e).1, f check_c2bb5514f5c1_7.subject) :=
  ⟨recorded_iff check_c2bb5514f5c1_7 e, outcome_independent check_c2bb5514f5c1_7 e f⟩
example : tests check_c2bb5514f5c1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十七条（节选）　本市加强水环境治理和保护，统筹水资源保护、水污染防治、水生态修复、水域岸线管理保护，完善河湖管护规范体系，改善河湖水系连通状况，恢复河湖生态流量。
工作措施与目标分列核对
-/
def check_f0b4232fc984_47 : Rule :=
  ⟨"本市", ["加强"], "水环境治理和保护，统筹水资源保护、水污染防治、水生态修复、水域岸线管理保护，完善河湖管护规范体系，改善河湖水系连通状况，恢复河湖生态流量"⟩
theorem rule_f0b4232fc984_47 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_47 e).1 = .recorded ↔
      check_f0b4232fc984_47.verbs ≠ [] ∧ e.scope check_f0b4232fc984_47.context = .yes ∧
      e.sameSubject check_f0b4232fc984_47.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_47.verbs, e.measure v check_f0b4232fc984_47.subject = .yes) ∧
    review check_f0b4232fc984_47 {e with outcome := f} = ((review check_f0b4232fc984_47 e).1, f check_f0b4232fc984_47.subject) :=
  ⟨recorded_iff check_f0b4232fc984_47 e, outcome_independent check_f0b4232fc984_47 e f⟩
example : tests check_f0b4232fc984_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第八十八条（节选）　本市推动将生态文明之都建设融入基层治理创新，健全基层网格化管理，加强人民调解、行政调解、司法调解等联动，化解生态环境领域矛盾纠纷。
工作措施与目标分列核对
-/
def check_f0b4232fc984_88 : Rule :=
  ⟨"本市", ["推动"], "将生态文明之都建设融入基层治理创新，健全基层网格化管理，加强人民调解、行政调解、司法调解等联动，化解生态环境领域矛盾纠纷"⟩
theorem rule_f0b4232fc984_88 (e : Evidence) (f : String → Fact) :
    ((review check_f0b4232fc984_88 e).1 = .recorded ↔
      check_f0b4232fc984_88.verbs ≠ [] ∧ e.scope check_f0b4232fc984_88.context = .yes ∧
      e.sameSubject check_f0b4232fc984_88.subject = .yes ∧
      ∀ v ∈ check_f0b4232fc984_88.verbs, e.measure v check_f0b4232fc984_88.subject = .yes) ∧
    review check_f0b4232fc984_88 {e with outcome := f} = ((review check_f0b4232fc984_88 e).1, f check_f0b4232fc984_88.subject) :=
  ⟨recorded_iff check_f0b4232fc984_88 e, outcome_independent check_f0b4232fc984_88 e f⟩
example : tests check_f0b4232fc984_88 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四条（节选）　本市推动生活垃圾分类全流程数智化管理，实现各环节数据互联互通、实时溯源追踪，不断提升精细化、智能化管理水平。
工作措施与目标分列核对
-/
def check_29d522835563_4 : Rule :=
  ⟨"本市", ["推动"], "生活垃圾分类全流程数智化管理，实现各环节数据互联互通、实时溯源追踪，不断提升精细化、智能化管理水平"⟩
theorem rule_29d522835563_4 (e : Evidence) (f : String → Fact) :
    ((review check_29d522835563_4 e).1 = .recorded ↔
      check_29d522835563_4.verbs ≠ [] ∧ e.scope check_29d522835563_4.context = .yes ∧
      e.sameSubject check_29d522835563_4.subject = .yes ∧
      ∀ v ∈ check_29d522835563_4.verbs, e.measure v check_29d522835563_4.subject = .yes) ∧
    review check_29d522835563_4 {e with outcome := f} = ((review check_29d522835563_4 e).1, f check_29d522835563_4.subject) :=
  ⟨recorded_iff check_29d522835563_4 e, outcome_independent check_29d522835563_4 e f⟩
example : tests check_29d522835563_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十四条（节选）　本市推行净菜上市、洁净农副产品进城。
工作措施与目标分列核对
-/
def check_29d522835563_24 : Rule :=
  ⟨"本市", ["推行"], "净菜上市、洁净农副产品进城"⟩
theorem rule_29d522835563_24 (e : Evidence) (f : String → Fact) :
    ((review check_29d522835563_24 e).1 = .recorded ↔
      check_29d522835563_24.verbs ≠ [] ∧ e.scope check_29d522835563_24.context = .yes ∧
      e.sameSubject check_29d522835563_24.subject = .yes ∧
      ∀ v ∈ check_29d522835563_24.verbs, e.measure v check_29d522835563_24.subject = .yes) ∧
    review check_29d522835563_24 {e with outcome := f} = ((review check_29d522835563_24 e).1, f check_29d522835563_24.subject) :=
  ⟨recorded_iff check_29d522835563_24 e, outcome_independent check_29d522835563_24 e f⟩
example : tests check_29d522835563_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十七条（节选）　本市依法推进社会信用体系建设，建立健全守信激励和失信惩戒制度，预防和减少因不诚信行为引发的矛盾纠纷，营造诚实守信的社会环境。
工作措施与目标分列核对
-/
def check_903ecd00d8eb_17 : Rule :=
  ⟨"本市依法", ["推进"], "社会信用体系建设，建立健全守信激励和失信惩戒制度，预防和减少因不诚信行为引发的矛盾纠纷，营造诚实守信的社会环境"⟩
theorem rule_903ecd00d8eb_17 (e : Evidence) (f : String → Fact) :
    ((review check_903ecd00d8eb_17 e).1 = .recorded ↔
      check_903ecd00d8eb_17.verbs ≠ [] ∧ e.scope check_903ecd00d8eb_17.context = .yes ∧
      e.sameSubject check_903ecd00d8eb_17.subject = .yes ∧
      ∀ v ∈ check_903ecd00d8eb_17.verbs, e.measure v check_903ecd00d8eb_17.subject = .yes) ∧
    review check_903ecd00d8eb_17 {e with outcome := f} = ((review check_903ecd00d8eb_17 e).1, f check_903ecd00d8eb_17.subject) :=
  ⟨recorded_iff check_903ecd00d8eb_17 e, outcome_independent check_903ecd00d8eb_17 e f⟩
example : tests check_903ecd00d8eb_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十五条（节选）　鼓励和扶持科技工作者从事科普作品创作、产品研发、文化创新，科普成果作为科技工作者相应工作业绩考核的依据。
两项措施逐项核对
-/
def check_beb278225c00_35 : Rule :=
  ⟨"", ["鼓励", "扶持"], "科技工作者从事科普作品创作、产品研发、文化创新，科普成果作为科技工作者相应工作业绩考核的依据"⟩
theorem rule_beb278225c00_35 (e : Evidence) (f : String → Fact) :
    ((review check_beb278225c00_35 e).1 = .recorded ↔
      check_beb278225c00_35.verbs ≠ [] ∧ e.scope check_beb278225c00_35.context = .yes ∧
      e.sameSubject check_beb278225c00_35.subject = .yes ∧
      ∀ v ∈ check_beb278225c00_35.verbs, e.measure v check_beb278225c00_35.subject = .yes) ∧
    review check_beb278225c00_35 {e with outcome := f} = ((review check_beb278225c00_35 e).1, f check_beb278225c00_35.subject) :=
  ⟨recorded_iff check_beb278225c00_35 e, outcome_independent check_beb278225c00_35 e f⟩
example : tests check_beb278225c00_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十条（节选）　市和区、县（市）人民政府应当积极培育和发展技术市场，促进技术贸易和技术服务，鼓励技术要素参与收益分配，促进科学技术成果转化为现实生产力。
两项措施逐项核对
-/
def check_36a13ff6c870_10 : Rule :=
  ⟨"市和区、县（市）人民政府应当积极", ["培育", "发展"], "技术市场，促进技术贸易和技术服务，鼓励技术要素参与收益分配，促进科学技术成果转化为现实生产力"⟩
theorem rule_36a13ff6c870_10 (e : Evidence) (f : String → Fact) :
    ((review check_36a13ff6c870_10 e).1 = .recorded ↔
      check_36a13ff6c870_10.verbs ≠ [] ∧ e.scope check_36a13ff6c870_10.context = .yes ∧
      e.sameSubject check_36a13ff6c870_10.subject = .yes ∧
      ∀ v ∈ check_36a13ff6c870_10.verbs, e.measure v check_36a13ff6c870_10.subject = .yes) ∧
    review check_36a13ff6c870_10 {e with outcome := f} = ((review check_36a13ff6c870_10 e).1, f check_36a13ff6c870_10.subject) :=
  ⟨recorded_iff check_36a13ff6c870_10 e, outcome_independent check_36a13ff6c870_10 e f⟩
example : tests check_36a13ff6c870_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第十五条（节选）　支持老字号企业挖掘西湖龙井茶传统文化内涵，鼓励西湖龙井茶企业加强企业文化建设，支持优秀企业文化的展示和传播，创建特色鲜明的西湖龙井茶企业文化体系。
工作措施与目标分列核对
-/
def check_102a912afffd_15 : Rule :=
  ⟨"", ["支持"], "老字号企业挖掘西湖龙井茶传统文化内涵，鼓励西湖龙井茶企业加强企业文化建设，支持优秀企业文化的展示和传播，创建特色鲜明的西湖龙井茶企业文化体系"⟩
theorem rule_102a912afffd_15 (e : Evidence) (f : String → Fact) :
    ((review check_102a912afffd_15 e).1 = .recorded ↔
      check_102a912afffd_15.verbs ≠ [] ∧ e.scope check_102a912afffd_15.context = .yes ∧
      e.sameSubject check_102a912afffd_15.subject = .yes ∧
      ∀ v ∈ check_102a912afffd_15.verbs, e.measure v check_102a912afffd_15.subject = .yes) ∧
    review check_102a912afffd_15 {e with outcome := f} = ((review check_102a912afffd_15 e).1, f check_102a912afffd_15.subject) :=
  ⟨recorded_iff check_102a912afffd_15 e, outcome_independent check_102a912afffd_15 e f⟩
example : tests check_102a912afffd_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二十八条（节选）　鼓励金融机构开发适合杭州老字号发展的金融产品，鼓励符合条件的社会资本发起设立杭州老字号发展基金，鼓励对具有发展潜力的杭州老字号市场主体进行投资。
工作措施与目标分列核对
-/
def check_c161619ed6b6_28 : Rule :=
  ⟨"", ["鼓励"], "金融机构开发适合杭州老字号发展的金融产品，鼓励符合条件的社会资本发起设立杭州老字号发展基金，鼓励对具有发展潜力的杭州老字号市场主体进行投资"⟩
theorem rule_c161619ed6b6_28 (e : Evidence) (f : String → Fact) :
    ((review check_c161619ed6b6_28 e).1 = .recorded ↔
      check_c161619ed6b6_28.verbs ≠ [] ∧ e.scope check_c161619ed6b6_28.context = .yes ∧
      e.sameSubject check_c161619ed6b6_28.subject = .yes ∧
      ∀ v ∈ check_c161619ed6b6_28.verbs, e.measure v check_c161619ed6b6_28.subject = .yes) ∧
    review check_c161619ed6b6_28 {e with outcome := f} = ((review check_c161619ed6b6_28 e).1, f check_c161619ed6b6_28.subject) :=
  ⟨recorded_iff check_c161619ed6b6_28 e, outcome_independent check_c161619ed6b6_28 e f⟩
example : tests check_c161619ed6b6_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二十四条（节选）　钱塘新区管委会应当深化简政放权、放管结合、优化服务改革，提升政务服务能力和水平，为市场主体投资兴业营造稳定、公平、透明、可预期的营商环境。
工作措施与目标分列核对
-/
def check_00a0a3d1088b_24 : Rule :=
  ⟨"钱塘新区管委会应当", ["深化"], "简政放权、放管结合、优化服务改革，提升政务服务能力和水平，为市场主体投资兴业营造稳定、公平、透明、可预期的营商环境"⟩
theorem rule_00a0a3d1088b_24 (e : Evidence) (f : String → Fact) :
    ((review check_00a0a3d1088b_24 e).1 = .recorded ↔
      check_00a0a3d1088b_24.verbs ≠ [] ∧ e.scope check_00a0a3d1088b_24.context = .yes ∧
      e.sameSubject check_00a0a3d1088b_24.subject = .yes ∧
      ∀ v ∈ check_00a0a3d1088b_24.verbs, e.measure v check_00a0a3d1088b_24.subject = .yes) ∧
    review check_00a0a3d1088b_24 {e with outcome := f} = ((review check_00a0a3d1088b_24 e).1, f check_00a0a3d1088b_24.subject) :=
  ⟨recorded_iff check_00a0a3d1088b_24 e, outcome_independent check_00a0a3d1088b_24 e f⟩
example : tests check_00a0a3d1088b_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十条（节选）　高新区管委会应当深化人事制度改革，建立健全专业聘用制人员管理制度，创新绩效激励机制和多元引才机制。
工作措施与目标分列核对
-/
def check_d85438399aa2_10 : Rule :=
  ⟨"高新区管委会应当", ["深化"], "人事制度改革，建立健全专业聘用制人员管理制度，创新绩效激励机制和多元引才机制"⟩
theorem rule_d85438399aa2_10 (e : Evidence) (f : String → Fact) :
    ((review check_d85438399aa2_10 e).1 = .recorded ↔
      check_d85438399aa2_10.verbs ≠ [] ∧ e.scope check_d85438399aa2_10.context = .yes ∧
      e.sameSubject check_d85438399aa2_10.subject = .yes ∧
      ∀ v ∈ check_d85438399aa2_10.verbs, e.measure v check_d85438399aa2_10.subject = .yes) ∧
    review check_d85438399aa2_10 {e with outcome := f} = ((review check_d85438399aa2_10 e).1, f check_d85438399aa2_10.subject) :=
  ⟨recorded_iff check_d85438399aa2_10 e, outcome_independent check_d85438399aa2_10 e f⟩
example : tests check_d85438399aa2_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
