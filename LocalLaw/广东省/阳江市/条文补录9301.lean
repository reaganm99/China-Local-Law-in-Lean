import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第二十一条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_39c4f781ddd1_21 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_39c4f781ddd1_21 (i : Nat) (e : Evidence) :
    review check_39c4f781ddd1_21 i e = positive check_39c4f781ddd1_21.mode ↔
    e.scope check_39c4f781ddd1_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39c4f781ddd1_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_39c4f781ddd1_21 i e
example : tests check_39c4f781ddd1_21 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第三十四条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的；（二）市人民代表大会授权常务委员会作出规定的；（三）法律规定可以由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_39c4f781ddd1_34 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的", "市人民代表大会授权常务委员会作出规定的", "法律规定可以由设区的市制定地方性法规的"]⟩
theorem rule_39c4f781ddd1_34 (i : Nat) (e : Evidence) :
    review check_39c4f781ddd1_34 i e = positive check_39c4f781ddd1_34.mode ↔
    e.scope check_39c4f781ddd1_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39c4f781ddd1_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_39c4f781ddd1_34 i e
example : tests check_39c4f781ddd1_34 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第十五条（节选）　在文明旅游方面，自觉遵守下列行为规范：（一）遵守旅游文明行为指南和公约；（二）尊重当地的文化传统、风俗习惯、宗教信仰和礼仪禁忌；（三）服从景区景点管理，爱护旅游公共设施，不得破坏、损毁文物古迹；（四）野餐、露营等活动结束后应当及时清理垃圾；（五）旅行社应当加强导游管理，引导文明旅游；（六）其他文明旅游行为规范。
按项核对办理规定
-/
def check_f9df0532b0de_15 : Rule :=
  ⟨"在文明旅游方面，自觉遵守下列行为规范：", .standard, ["遵守旅游文明行为指南和公约", "尊重当地的文化传统、风俗习惯、宗教信仰和礼仪禁忌", "服从景区景点管理，爱护旅游公共设施，不得破坏、损毁文物古迹", "野餐、露营等活动结束后应当及时清理垃圾", "旅行社应当加强导游管理，引导文明旅游", "其他文明旅游行为规范"]⟩
theorem rule_f9df0532b0de_15 (i : Nat) (e : Evidence) :
    review check_f9df0532b0de_15 i e = positive check_f9df0532b0de_15.mode ↔
    e.scope check_f9df0532b0de_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df0532b0de_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9df0532b0de_15 i e
example : tests check_f9df0532b0de_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十一条（节选）　在文明经营方面，自觉遵守下列行为规范：（一）明码标价，诚信经营，礼貌待客；（二）不得制作、销售假冒伪劣商品；（三）不得作虚假或者引人误解的宣传；（四）不乱摆乱卖，不占道经营，摊位规范整洁；（五）其他文明经营行为规范。
按项核对办理规定
-/
def check_f9df0532b0de_21 : Rule :=
  ⟨"在文明经营方面，自觉遵守下列行为规范：", .standard, ["明码标价，诚信经营，礼貌待客", "不得制作、销售假冒伪劣商品", "不得作虚假或者引人误解的宣传", "不乱摆乱卖，不占道经营，摊位规范整洁", "其他文明经营行为规范"]⟩
theorem rule_f9df0532b0de_21 (i : Nat) (e : Evidence) :
    review check_f9df0532b0de_21 i e = positive check_f9df0532b0de_21.mode ↔
    e.scope check_f9df0532b0de_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df0532b0de_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9df0532b0de_21 i e
example : tests check_f9df0532b0de_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十三条（节选）　在勤俭节约、绿色低碳方面，倡导下列文明健康的生活方式和行为：（一）节约水、电、纸、燃油、燃气等资源；（二）践行绿色消费，拒绝高污染、高环境风险产品，减少和避免使用一次性用品和过度包装商品，改造利用或交流捐赠闲置物品；（三）选择低碳出行，优先选择步行、使用非机动车或者乘坐公共交通工具出行，家庭用车优先选择新能源或节能型汽车；（四）其他文明健康的生活方式和行为。
按项核对政策支持
-/
def check_f9df0532b0de_23 : Rule :=
  ⟨"在勤俭节约、绿色低碳方面，倡导下列文明健康的生活方式和行为：", .support, ["节约水、电、纸、燃油、燃气等资源", "践行绿色消费，拒绝高污染、高环境风险产品，减少和避免使用一次性用品和过度包装商品，改造利用或交流捐赠闲置物品", "选择低碳出行，优先选择步行、使用非机动车或者乘坐公共交通工具出行，家庭用车优先选择新能源或节能型汽车", "其他文明健康的生活方式和行为"]⟩
theorem rule_f9df0532b0de_23 (i : Nat) (e : Evidence) :
    review check_f9df0532b0de_23 i e = positive check_f9df0532b0de_23.mode ↔
    e.scope check_f9df0532b0de_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df0532b0de_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9df0532b0de_23 i e
example : tests check_f9df0532b0de_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十七条（节选）　在传承中华优秀传统文化方面，倡导下列行为：（一）传承中华优秀传统文化，保护和发展地方特色传统技艺、民俗文化、民间艺术等，鼓励申报各级各类非物质文化遗产代表性项目和代表性传承人；（二）加强对文物保护单位、历史文化街区、历史文化名镇名村、历史建筑等的保护；（三）主动向有关部门提供、捐献文史资料或者文物；（四）其他传承中华优秀传统文化的文明行为。
按项核对政策支持
-/
def check_f9df0532b0de_27 : Rule :=
  ⟨"在传承中华优秀传统文化方面，倡导下列行为：", .support, ["传承中华优秀传统文化，保护和发展地方特色传统技艺、民俗文化、民间艺术等，鼓励申报各级各类非物质文化遗产代表性项目和代表性传承人", "加强对文物保护单位、历史文化街区、历史文化名镇名村、历史建筑等的保护", "主动向有关部门提供、捐献文史资料或者文物", "其他传承中华优秀传统文化的文明行为"]⟩
theorem rule_f9df0532b0de_27 (i : Nat) (e : Evidence) :
    review check_f9df0532b0de_27 i e = positive check_f9df0532b0de_27.mode ↔
    e.scope check_f9df0532b0de_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9df0532b0de_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9df0532b0de_27 i e
example : tests check_f9df0532b0de_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
