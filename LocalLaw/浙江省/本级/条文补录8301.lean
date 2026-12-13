import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第一条（节选）　为了规范公益林和森林公园的建设、保护、利用和管理，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2aee70f4b30d_1 : Rule :=
  ⟨"规范公益林和森林公园的建设、保护、利用和管理", ["中华人民共和国森林法", "中华人民共和国森林法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_2aee70f4b30d_1 (e : Point → Fact) :
    review check_2aee70f4b30d_1 e = .consistent ↔
    e (.aim check_2aee70f4b30d_1.purpose) = .yes ∧ e (.localFacts check_2aee70f4b30d_1.locality) = .yes ∧
    (∀ s ∈ check_2aee70f4b30d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2aee70f4b30d_1.general, e (.general s) = .yes) :=
  consistent_iff check_2aee70f4b30d_1 e
example : tests check_2aee70f4b30d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第一条（节选）　为了公正及时解决劳动人事争议，保护当事人合法权益，促进劳动人事关系和谐稳定，根据《中华人民共和国劳动争议调解仲裁法》《事业单位人事管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ab03911eb670_1 : Rule :=
  ⟨"公正及时解决劳动人事争议，保护当事人合法权益，促进劳动人事关系和谐稳定", ["中华人民共和国劳动争议调解仲裁法", "事业单位人事管理条例"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_ab03911eb670_1 (e : Point → Fact) :
    review check_ab03911eb670_1 e = .consistent ↔
    e (.aim check_ab03911eb670_1.purpose) = .yes ∧ e (.localFacts check_ab03911eb670_1.locality) = .yes ∧
    (∀ s ∈ check_ab03911eb670_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab03911eb670_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab03911eb670_1 e
example : tests check_ab03911eb670_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第一条（节选）　为了鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人、受赠人和受益人的合法权益，促进经济和社会事业发展，根据《中华人民共和国慈善法》《中华人民共和国公益事业捐赠法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2e8ccd247d08_1 : Rule :=
  ⟨"鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人、受赠人和受益人的合法权益，促进经济和社会事业发展", ["中华人民共和国慈善法", "中华人民共和国公益事业捐赠法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_2e8ccd247d08_1 (e : Point → Fact) :
    review check_2e8ccd247d08_1 e = .consistent ↔
    e (.aim check_2e8ccd247d08_1.purpose) = .yes ∧ e (.localFacts check_2e8ccd247d08_1.locality) = .yes ∧
    (∀ s ∈ check_2e8ccd247d08_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2e8ccd247d08_1.general, e (.general s) = .yes) :=
  consistent_iff check_2e8ccd247d08_1 e
example : tests check_2e8ccd247d08_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第一条（节选）　为了规范发展规划编制管理，健全发展规划制度体系，保障发展规划有效实施，强化发展规划对本省国民经济和社会发展的战略导向作用，推动高质量发展建设共同富裕示范区，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_df5b44209454_1 : Rule :=
  ⟨"规范发展规划编制管理，健全发展规划制度体系，保障发展规划有效实施，强化发展规划对本省国民经济和社会发展的战略导向作用，推动高质量发展建设共同富裕示范区", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_df5b44209454_1 (e : Point → Fact) :
    review check_df5b44209454_1 e = .consistent ↔
    e (.aim check_df5b44209454_1.purpose) = .yes ∧ e (.localFacts check_df5b44209454_1.locality) = .yes ∧
    (∀ s ∈ check_df5b44209454_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_df5b44209454_1.general, e (.general s) = .yes) :=
  consistent_iff check_df5b44209454_1 e
example : tests check_df5b44209454_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第一条（节选）　为了保障和规范本省各级人民代表大会常务委员会依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_3c66e5e410a9_1 : Rule :=
  ⟨"保障和规范本省各级人民代表大会常务委员会依法行使讨论、决定重大事项的职权", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等有关法律的规定", "结合本省实际"⟩
theorem rule_3c66e5e410a9_1 (e : Point → Fact) :
    review check_3c66e5e410a9_1 e = .consistent ↔
    e (.aim check_3c66e5e410a9_1.purpose) = .yes ∧ e (.localFacts check_3c66e5e410a9_1.locality) = .yes ∧
    (∀ s ∈ check_3c66e5e410a9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3c66e5e410a9_1.general, e (.general s) = .yes) :=
  consistent_iff check_3c66e5e410a9_1 e
example : tests check_3c66e5e410a9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第一条（节选）　为了繁荣发展哲学社会科学事业，建设哲学社会科学强省，为推进中国特色社会主义共同富裕先行和省域现代化先行提供思想理论支撑和智力支持，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_847150fa57fb_1 : Rule :=
  ⟨"繁荣发展哲学社会科学事业，建设哲学社会科学强省，为推进中国特色社会主义共同富裕先行和省域现代化先行提供思想理论支撑和智力支持", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_847150fa57fb_1 (e : Point → Fact) :
    review check_847150fa57fb_1 e = .consistent ↔
    e (.aim check_847150fa57fb_1.purpose) = .yes ∧ e (.localFacts check_847150fa57fb_1.locality) = .yes ∧
    (∀ s ∈ check_847150fa57fb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_847150fa57fb_1.general, e (.general s) = .yes) :=
  consistent_iff check_847150fa57fb_1 e
example : tests check_847150fa57fb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第一条（节选）　为加强土地监察工作，保障土地管理法律、法规的实施，准确、及时查处土地违法行为，根据国家有关法律、法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_148161758c79_1 : Rule :=
  ⟨"加强土地监察工作，保障土地管理法律、法规的实施，准确、及时查处土地违法行为", [], some "国家有关法律、法规规定", "结合本省实际"⟩
theorem rule_148161758c79_1 (e : Point → Fact) :
    review check_148161758c79_1 e = .consistent ↔
    e (.aim check_148161758c79_1.purpose) = .yes ∧ e (.localFacts check_148161758c79_1.locality) = .yes ∧
    (∀ s ∈ check_148161758c79_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_148161758c79_1.general, e (.general s) = .yes) :=
  consistent_iff check_148161758c79_1 e
example : tests check_148161758c79_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第一条（节选）　为了加强城市景观风貌规划设计和管理，营造美丽宜居环境，改善空间品质，彰显地域特色，提升城市发展软实力，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_13650b78b3d6_1 : Rule :=
  ⟨"加强城市景观风貌规划设计和管理，营造美丽宜居环境，改善空间品质，彰显地域特色，提升城市发展软实力", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_13650b78b3d6_1 (e : Point → Fact) :
    review check_13650b78b3d6_1 e = .consistent ↔
    e (.aim check_13650b78b3d6_1.purpose) = .yes ∧ e (.localFacts check_13650b78b3d6_1.locality) = .yes ∧
    (∀ s ∈ check_13650b78b3d6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_13650b78b3d6_1.general, e (.general s) = .yes) :=
  consistent_iff check_13650b78b3d6_1 e
example : tests check_13650b78b3d6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第一条（节选）　为了保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_d911870738d1_1 : Rule :=
  ⟨"保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设", ["中华人民共和国村民委员会组织法"], none, "结合本省实际"⟩
theorem rule_d911870738d1_1 (e : Point → Fact) :
    review check_d911870738d1_1 e = .consistent ↔
    e (.aim check_d911870738d1_1.purpose) = .yes ∧ e (.localFacts check_d911870738d1_1.locality) = .yes ∧
    (∀ s ∈ check_d911870738d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d911870738d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_d911870738d1_1 e
example : tests check_d911870738d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第一条（节选）　为了加强审计监督，规范审计行为，维护财政经济秩序，提高财政资金使用效益，促进廉政建设，服务省域治理现代化，保障经济社会持续健康发展，根据《中华人民共和国审计法》《中华人民共和国审计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0c47ceb99515_1 : Rule :=
  ⟨"加强审计监督，规范审计行为，维护财政经济秩序，提高财政资金使用效益，促进廉政建设，服务省域治理现代化，保障经济社会持续健康发展", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_0c47ceb99515_1 (e : Point → Fact) :
    review check_0c47ceb99515_1 e = .consistent ↔
    e (.aim check_0c47ceb99515_1.purpose) = .yes ∧ e (.localFacts check_0c47ceb99515_1.locality) = .yes ∧
    (∀ s ∈ check_0c47ceb99515_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0c47ceb99515_1.general, e (.general s) = .yes) :=
  consistent_iff check_0c47ceb99515_1 e
example : tests check_0c47ceb99515_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第一条（节选）　为了促进家庭教育事业发展，保障未成年人健康成长，增进家庭幸福和社会和谐，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_454992841977_1 : Rule :=
  ⟨"促进家庭教育事业发展，保障未成年人健康成长，增进家庭幸福和社会和谐", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_454992841977_1 (e : Point → Fact) :
    review check_454992841977_1 e = .consistent ↔
    e (.aim check_454992841977_1.purpose) = .yes ∧ e (.localFacts check_454992841977_1.locality) = .yes ∧
    (∀ s ∈ check_454992841977_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_454992841977_1.general, e (.general s) = .yes) :=
  consistent_iff check_454992841977_1 e
example : tests check_454992841977_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第一条（节选）　为了高水平推进平安浙江、平安中国示范区建设，构建共建共治共享社会治理格局，维护国家安全、社会安定和人民安宁，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_444d655d7443_1 : Rule :=
  ⟨"高水平推进平安浙江、平安中国示范区建设，构建共建共治共享社会治理格局，维护国家安全、社会安定和人民安宁", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_444d655d7443_1 (e : Point → Fact) :
    review check_444d655d7443_1 e = .consistent ↔
    e (.aim check_444d655d7443_1.purpose) = .yes ∧ e (.localFacts check_444d655d7443_1.locality) = .yes ∧
    (∀ s ∈ check_444d655d7443_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_444d655d7443_1.general, e (.general s) = .yes) :=
  consistent_iff check_444d655d7443_1 e
example : tests check_444d655d7443_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第一条（节选）　为加强对建设工程勘察设计的管理，规范建设工程勘察设计行为，保证建设工程质量，提高投资效益，维护社会公共利益，根据国家法律、法规的有关规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_9a4dde59e5ff_1 : Rule :=
  ⟨"加强对建设工程勘察设计的管理，规范建设工程勘察设计行为，保证建设工程质量，提高投资效益，维护社会公共利益", [], some "国家法律、法规的有关规定", "结合本省实际"⟩
theorem rule_9a4dde59e5ff_1 (e : Point → Fact) :
    review check_9a4dde59e5ff_1 e = .consistent ↔
    e (.aim check_9a4dde59e5ff_1.purpose) = .yes ∧ e (.localFacts check_9a4dde59e5ff_1.locality) = .yes ∧
    (∀ s ∈ check_9a4dde59e5ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9a4dde59e5ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_9a4dde59e5ff_1 e
example : tests check_9a4dde59e5ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第一条（节选）　为了深化开发区管理制度改革，规范开发区管理和服务，激发创新活力和内生动力，加快发展新质生产力，以高水平对外开放促进深层次改革、高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_5c1378a6bab0_1 : Rule :=
  ⟨"深化开发区管理制度改革，规范开发区管理和服务，激发创新活力和内生动力，加快发展新质生产力，以高水平对外开放促进深层次改革、高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_5c1378a6bab0_1 (e : Point → Fact) :
    review check_5c1378a6bab0_1 e = .consistent ↔
    e (.aim check_5c1378a6bab0_1.purpose) = .yes ∧ e (.localFacts check_5c1378a6bab0_1.locality) = .yes ∧
    (∀ s ∈ check_5c1378a6bab0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5c1378a6bab0_1.general, e (.general s) = .yes) :=
  consistent_iff check_5c1378a6bab0_1 e
example : tests check_5c1378a6bab0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第一条（节选）　为了规范快递业经营服务行为，保护消费者、快递从业人员和快递经营企业等各方主体合法权益，促进快递业高质量发展，根据《中华人民共和国邮政法》《快递暂行条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8621638f3179_1 : Rule :=
  ⟨"规范快递业经营服务行为，保护消费者、快递从业人员和快递经营企业等各方主体合法权益，促进快递业高质量发展", ["中华人民共和国邮政法", "快递暂行条例"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_8621638f3179_1 (e : Point → Fact) :
    review check_8621638f3179_1 e = .consistent ↔
    e (.aim check_8621638f3179_1.purpose) = .yes ∧ e (.localFacts check_8621638f3179_1.locality) = .yes ∧
    (∀ s ∈ check_8621638f3179_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8621638f3179_1.general, e (.general s) = .yes) :=
  consistent_iff check_8621638f3179_1 e
example : tests check_8621638f3179_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第一条（节选）　为了促进技术交易，加速技术成果转化，维护技术市场秩序，保障技术交易当事人的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_ab5d506e1e08_1 : Rule :=
  ⟨"促进技术交易，加速技术成果转化，维护技术市场秩序，保障技术交易当事人的合法权益", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_ab5d506e1e08_1 (e : Point → Fact) :
    review check_ab5d506e1e08_1 e = .consistent ↔
    e (.aim check_ab5d506e1e08_1.purpose) = .yes ∧ e (.localFacts check_ab5d506e1e08_1.locality) = .yes ∧
    (∀ s ∈ check_ab5d506e1e08_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab5d506e1e08_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab5d506e1e08_1 e
example : tests check_ab5d506e1e08_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，引导未成年人树立和践行社会主义核心价值观，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ccccba7c81f0_1 : Rule :=
  ⟨"保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，引导未成年人树立和践行社会主义核心价值观，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ccccba7c81f0_1 (e : Point → Fact) :
    review check_ccccba7c81f0_1 e = .consistent ↔
    e (.aim check_ccccba7c81f0_1.purpose) = .yes ∧ e (.localFacts check_ccccba7c81f0_1.locality) = .yes ∧
    (∀ s ∈ check_ccccba7c81f0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ccccba7c81f0_1.general, e (.general s) = .yes) :=
  consistent_iff check_ccccba7c81f0_1 e
example : tests check_ccccba7c81f0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第一条（节选）　为了保障民用机场规范建设和安全有序运营，促进低空飞行应用，推动航空产业发展，高水平建设民用航空强省，根据《中华人民共和国民用航空法》《民用机场管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a1ecc1898a52_1 : Rule :=
  ⟨"保障民用机场规范建设和安全有序运营，促进低空飞行应用，推动航空产业发展，高水平建设民用航空强省", ["中华人民共和国民用航空法", "民用机场管理条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a1ecc1898a52_1 (e : Point → Fact) :
    review check_a1ecc1898a52_1 e = .consistent ↔
    e (.aim check_a1ecc1898a52_1.purpose) = .yes ∧ e (.localFacts check_a1ecc1898a52_1.locality) = .yes ∧
    (∀ s ∈ check_a1ecc1898a52_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a1ecc1898a52_1.general, e (.general s) = .yes) :=
  consistent_iff check_a1ecc1898a52_1 e
example : tests check_a1ecc1898a52_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康，维护生态安全，推进生态文明建设，高水平建设美丽浙江，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2f965052cd82_1 : Rule :=
  ⟨"保护和改善生态环境，防治污染和其他公害，保障公众健康，维护生态安全，推进生态文明建设，高水平建设美丽浙江，促进经济社会可持续发展", ["中华人民共和国生态环境法典"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_2f965052cd82_1 (e : Point → Fact) :
    review check_2f965052cd82_1 e = .consistent ↔
    e (.aim check_2f965052cd82_1.purpose) = .yes ∧ e (.localFacts check_2f965052cd82_1.locality) = .yes ∧
    (∀ s ∈ check_2f965052cd82_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2f965052cd82_1.general, e (.general s) = .yes) :=
  consistent_iff check_2f965052cd82_1 e
example : tests check_2f965052cd82_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第一条（节选）　为了保障和规范红十字会依法履行职责，促进红十字事业发展，弘扬人道、博爱、奉献的红十字精神，践行社会主义核心价值观，保护人的生命和健康，维护人的尊严，根据《中华人民共和国红十字会法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2f95ac4c9517_1 : Rule :=
  ⟨"保障和规范红十字会依法履行职责，促进红十字事业发展，弘扬人道、博爱、奉献的红十字精神，践行社会主义核心价值观，保护人的生命和健康，维护人的尊严", ["中华人民共和国红十字会法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_2f95ac4c9517_1 (e : Point → Fact) :
    review check_2f95ac4c9517_1 e = .consistent ↔
    e (.aim check_2f95ac4c9517_1.purpose) = .yes ∧ e (.localFacts check_2f95ac4c9517_1.locality) = .yes ∧
    (∀ s ∈ check_2f95ac4c9517_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2f95ac4c9517_1.general, e (.general s) = .yes) :=
  consistent_iff check_2f95ac4c9517_1 e
example : tests check_2f95ac4c9517_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第一条（节选）　为了加强和规范街道人大工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ce53aa3e66e1_1 : Rule :=
  ⟨"加强和规范街道人大工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和有关法律", "结合本省实际"⟩
theorem rule_ce53aa3e66e1_1 (e : Point → Fact) :
    review check_ce53aa3e66e1_1 e = .consistent ↔
    e (.aim check_ce53aa3e66e1_1.purpose) = .yes ∧ e (.localFacts check_ce53aa3e66e1_1.locality) = .yes ∧
    (∀ s ∈ check_ce53aa3e66e1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ce53aa3e66e1_1.general, e (.general s) = .yes) :=
  consistent_iff check_ce53aa3e66e1_1 e
example : tests check_ce53aa3e66e1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第一条（节选）　为了保证食品安全，规范食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营行为，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》和有关法律、行政法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_e8f2963ffbec_1 : Rule :=
  ⟨"保证食品安全，规范食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营行为，保障公众身体健康和生命安全", ["中华人民共和国食品安全法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_e8f2963ffbec_1 (e : Point → Fact) :
    review check_e8f2963ffbec_1 e = .consistent ↔
    e (.aim check_e8f2963ffbec_1.purpose) = .yes ∧ e (.localFacts check_e8f2963ffbec_1.locality) = .yes ∧
    (∀ s ∈ check_e8f2963ffbec_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e8f2963ffbec_1.general, e (.general s) = .yes) :=
  consistent_iff check_e8f2963ffbec_1 e
example : tests check_e8f2963ffbec_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第一条（节选）　为了以高质量发展促进共同富裕示范区建设，推动人的全面发展和社会全面进步，根据《中共中央国务院关于支持浙江高质量发展建设共同富裕示范区的意见》和有关法律、行政法规规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_968e59c30dc9_1 : Rule :=
  ⟨"以高质量发展促进共同富裕示范区建设，推动人的全面发展和社会全面进步", ["中共中央国务院关于支持浙江高质量发展建设共同富裕示范区的意见"], some "和有关法律、行政法规规定", "结合本省实际"⟩
theorem rule_968e59c30dc9_1 (e : Point → Fact) :
    review check_968e59c30dc9_1 e = .consistent ↔
    e (.aim check_968e59c30dc9_1.purpose) = .yes ∧ e (.localFacts check_968e59c30dc9_1.locality) = .yes ∧
    (∀ s ∈ check_968e59c30dc9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_968e59c30dc9_1.general, e (.general s) = .yes) :=
  consistent_iff check_968e59c30dc9_1 e
example : tests check_968e59c30dc9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
