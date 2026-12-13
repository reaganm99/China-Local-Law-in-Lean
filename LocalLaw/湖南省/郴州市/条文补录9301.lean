import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三十五条（节选）　鼓励、支持公民、法人或者其他组织通过下列方式依法参与历史文化名城、名镇、名村的利用：（一）设立博物馆、陈列馆、纪念馆、图书馆、艺术馆；（二）开办文化客栈、民宿；（三）建立中小学生教育体验基地；（四）设置非物质文化遗产传承人工作室、传习所等；（五）开展地方传统文化研究、民间艺术表演活动；（六）制作、展示、经营传统手工业；（七）利用历史文化资源打造区域品牌，开发具有地方特色的文化艺术衍生品；（八）符合法律、法规规定的其他方式。
按项核对政策支持
-/
def check_4b5aa0d8d87f_35 : Rule :=
  ⟨"鼓励、支持公民、法人或者其他组织通过下列方式依法参与历史文化名城、名镇、名村的利用：", .support, ["设立博物馆、陈列馆、纪念馆、图书馆、艺术馆", "开办文化客栈、民宿", "建立中小学生教育体验基地", "设置非物质文化遗产传承人工作室、传习所等", "开展地方传统文化研究、民间艺术表演活动", "制作、展示、经营传统手工业", "利用历史文化资源打造区域品牌，开发具有地方特色的文化艺术衍生品", "符合法律、法规规定的其他方式"]⟩
theorem rule_4b5aa0d8d87f_35 (i : Nat) (e : Evidence) :
    review check_4b5aa0d8d87f_35 i e = positive check_4b5aa0d8d87f_35.mode ↔
    e.scope check_4b5aa0d8d87f_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b5aa0d8d87f_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b5aa0d8d87f_35 i e
example : tests check_4b5aa0d8d87f_35 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第十九条（节选）　倡导下列绿色健康生活文明行为：（一）文明就餐，推行分餐制，使用公筷公勺，不酗酒，不铺张浪费；（二）低碳生活，节约粮食、水、电、气等资源，优先使用节能和可循环利用的产品，减少塑料制品和一次性用品的使用，分类投放生活垃圾；（三）移风易俗，文明节俭操办婚丧喜庆事宜；（四）文明祭祀，抵制封建迷信活动；（五）绿色出行，优先选择乘坐、使用公共交通工具；（六）其他绿色健康生活文明行为。
按项核对政策支持
-/
def check_d2315485ce1c_19 : Rule :=
  ⟨"倡导下列绿色健康生活文明行为：", .support, ["文明就餐，推行分餐制，使用公筷公勺，不酗酒，不铺张浪费", "低碳生活，节约粮食、水、电、气等资源，优先使用节能和可循环利用的产品，减少塑料制品和一次性用品的使用，分类投放生活垃圾", "移风易俗，文明节俭操办婚丧喜庆事宜", "文明祭祀，抵制封建迷信活动", "绿色出行，优先选择乘坐、使用公共交通工具", "其他绿色健康生活文明行为"]⟩
theorem rule_d2315485ce1c_19 (i : Nat) (e : Evidence) :
    review check_d2315485ce1c_19 i e = positive check_d2315485ce1c_19.mode ↔
    e.scope check_d2315485ce1c_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2315485ce1c_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2315485ce1c_19 i e
example : tests check_d2315485ce1c_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
