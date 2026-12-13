import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第二十四条（节选）　下列事项的地方性法规，应当由市人民代表大会制定：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对办理要求
-/
def check_ef6133525b40_24 : Rule :=
  ⟨"下列事项的地方性法规，应当由市人民代表大会制定：", .duty, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_ef6133525b40_24 (i : Nat) (e : Evidence) :
    review check_ef6133525b40_24 i e = positive check_ef6133525b40_24.mode ↔
    e.scope check_ef6133525b40_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef6133525b40_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ef6133525b40_24 i e
example : tests check_ef6133525b40_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第十七条（节选）　在维护旅游文明方面，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统和宗教信仰，遵守旅游秩序，服从景区景点工作人员引导和管理；（二）爱护花草树木、文物古迹、自然景观和旅游设施；（三）遵守野生动植物保护规定；（四）维护景区公共卫生，自觉清理野外宿营、就餐产生的废弃物；（五）遵守出国、出境旅游文明行为指南和旅游目的地有关规定；（六）其他旅游文明行为规范。
按项核对办理规定
-/
def check_210403cce665_17 : Rule :=
  ⟨"在维护旅游文明方面，自觉遵守下列规定：", .standard, ["尊重当地风俗习惯、文化传统和宗教信仰，遵守旅游秩序，服从景区景点工作人员引导和管理", "爱护花草树木、文物古迹、自然景观和旅游设施", "遵守野生动植物保护规定", "维护景区公共卫生，自觉清理野外宿营、就餐产生的废弃物", "遵守出国、出境旅游文明行为指南和旅游目的地有关规定", "其他旅游文明行为规范"]⟩
theorem rule_210403cce665_17 (i : Nat) (e : Evidence) :
    review check_210403cce665_17 i e = positive check_210403cce665_17.mode ↔
    e.scope check_210403cce665_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_210403cce665_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_210403cce665_17 i e
example : tests check_210403cce665_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十条（节选）　在维护校园文明方面，自觉遵守下列规定：（一）坚持立德树人，定期开展文明行为教育和“好心茂名”文化教育实践活动；（二）加强师德师风建设，文明教学、关爱学生，不歧视、侮辱、体罚学生；（三）加强法治宣传教育，防止校园欺凌；（四）尊师重教，遵守学校规章制度，不扰乱教学秩序和危害师生人身安全；（五）其他校园文明行为规范。
按项核对办理规定
-/
def check_210403cce665_20 : Rule :=
  ⟨"在维护校园文明方面，自觉遵守下列规定：", .standard, ["坚持立德树人，定期开展文明行为教育和“好心茂名”文化教育实践活动", "加强师德师风建设，文明教学、关爱学生，不歧视、侮辱、体罚学生", "加强法治宣传教育，防止校园欺凌", "尊师重教，遵守学校规章制度，不扰乱教学秩序和危害师生人身安全", "其他校园文明行为规范"]⟩
theorem rule_210403cce665_20 (i : Nat) (e : Evidence) :
    review check_210403cce665_20 i e = positive check_210403cce665_20.mode ↔
    e.scope check_210403cce665_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_210403cce665_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_210403cce665_20 i e
example : tests check_210403cce665_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十四条（节选）　与气候条件密切相关的下列规划和建设项目，气象主管机构应当组织进行气候可行性论证：（一）国土空间规划；（二）国家重点建设工程、重大区域性经济开发项目；（三）大型太阳能、风能等气候资源开发利用建设项目；（四）其他依法应当进行气候可行性论证的规划和建设项目。
按项核对办理要求
-/
def check_ed55f0012df8_24 : Rule :=
  ⟨"与气候条件密切相关的下列规划和建设项目，气象主管机构应当组织进行气候可行性论证：", .duty, ["国土空间规划", "国家重点建设工程、重大区域性经济开发项目", "大型太阳能、风能等气候资源开发利用建设项目", "其他依法应当进行气候可行性论证的规划和建设项目"]⟩
theorem rule_ed55f0012df8_24 (i : Nat) (e : Evidence) :
    review check_ed55f0012df8_24 i e = positive check_ed55f0012df8_24.mode ↔
    e.scope check_ed55f0012df8_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ed55f0012df8_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ed55f0012df8_24 i e
example : tests check_ed55f0012df8_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
