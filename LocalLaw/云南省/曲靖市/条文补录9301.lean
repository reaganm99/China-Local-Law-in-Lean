import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七条（节选）　下列事项由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会制定的；（二）规范市人民代表大会自身活动的；（三）市人民代表大会认为重大事项应当由其制定地方性法规的。
按项核对地方立法事项
-/
def check_79d7e9ae22cb_7 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会制定的", "规范市人民代表大会自身活动的", "市人民代表大会认为重大事项应当由其制定地方性法规的"]⟩
theorem rule_79d7e9ae22cb_7 (i : Nat) (e : Evidence) :
    review check_79d7e9ae22cb_7 i e = positive check_79d7e9ae22cb_7.mode ↔
    e.scope check_79d7e9ae22cb_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79d7e9ae22cb_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79d7e9ae22cb_7 i e
example : tests check_79d7e9ae22cb_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第二十八条（节选）　鼓励、支持公民、法人和其他组织从事下列活动：（一）研究、传承铜商文化和非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究培训教育基地等；（二）组织有地方特色的文学、艺术、武术、民俗文化的研究、创作与展演；（三）制作和销售旅游特色纪念品、传统特色产品；（四）开发、收藏、展示、交易民间工艺品；（五）设立以展示会泽历史、文化、民俗等为主题的博物馆；（六）为名城保护提供技术支持、政策宣传、义务讲解等服务；（七）其他有利于名城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_0fee583408cd_28 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织从事下列活动：", .support, ["研究、传承铜商文化和非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究培训教育基地等", "组织有地方特色的文学、艺术、武术、民俗文化的研究、创作与展演", "制作和销售旅游特色纪念品、传统特色产品", "开发、收藏、展示、交易民间工艺品", "设立以展示会泽历史、文化、民俗等为主题的博物馆", "为名城保护提供技术支持、政策宣传、义务讲解等服务", "其他有利于名城保护和历史文化传承、传播的活动"]⟩
theorem rule_0fee583408cd_28 (i : Nat) (e : Evidence) :
    review check_0fee583408cd_28 i e = positive check_0fee583408cd_28.mode ↔
    e.scope check_0fee583408cd_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0fee583408cd_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0fee583408cd_28 i e
example : tests check_0fee583408cd_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十六条（节选）　鼓励养老服务机构或者其他专业机构，为失能老年人家庭照护者提供下列支持服务：（一）家庭照护知识和技能培训；（二）心理健康咨询和健康管理；（三）其他有助于支持家庭承担养老功能的服务。
按项核对政策支持
-/
def check_05e5cb713eb2_16 : Rule :=
  ⟨"鼓励养老服务机构或者其他专业机构，为失能老年人家庭照护者提供下列支持服务：", .support, ["家庭照护知识和技能培训", "心理健康咨询和健康管理", "其他有助于支持家庭承担养老功能的服务"]⟩
theorem rule_05e5cb713eb2_16 (i : Nat) (e : Evidence) :
    review check_05e5cb713eb2_16 i e = positive check_05e5cb713eb2_16.mode ↔
    e.scope check_05e5cb713eb2_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05e5cb713eb2_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05e5cb713eb2_16 i e
example : tests check_05e5cb713eb2_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十九条（节选）　支持养老服务机构依托社区（村）养老服务设施或者场所为老年人提供下列服务：（一）社区（村）日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务；（二）社区（村）短期托养服务，为失能、认知障碍、术后康复等老年人，提供阶段性的全日集中住宿和照料护理、精神慰藉、文化娱乐等服务；（三）开辟社区（村）养老服务设施或者其他公共服务设施专区，为老年人提供康复辅助器具的演示、体验等服务；（四）其他符合养老需求的服务。
按项核对政策支持
-/
def check_05e5cb713eb2_19 : Rule :=
  ⟨"支持养老服务机构依托社区（村）养老服务设施或者场所为老年人提供下列服务：", .support, ["社区（村）日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务", "社区（村）短期托养服务，为失能、认知障碍、术后康复等老年人，提供阶段性的全日集中住宿和照料护理、精神慰藉、文化娱乐等服务", "开辟社区（村）养老服务设施或者其他公共服务设施专区，为老年人提供康复辅助器具的演示、体验等服务", "其他符合养老需求的服务"]⟩
theorem rule_05e5cb713eb2_19 (i : Nat) (e : Evidence) :
    review check_05e5cb713eb2_19 i e = positive check_05e5cb713eb2_19.mode ↔
    e.scope check_05e5cb713eb2_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05e5cb713eb2_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05e5cb713eb2_19 i e
example : tests check_05e5cb713eb2_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
