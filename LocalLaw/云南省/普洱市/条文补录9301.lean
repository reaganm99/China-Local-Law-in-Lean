import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第十九条（节选）　倡导公民文明健康生活，自觉践行下列行为规范：（一）低碳生活，优先选择使用节能、节水、废物再生利用产品，节约水、电、油、气等公共资源；（二）绿色出行，优先选择乘坐、使用公共交通工具或者骑自行车、步行等；（三）适度合理包装，减少使用塑料袋、一次性餐具、一次性洗浴用具等一次性用品；（四）分类投放生活垃圾；（五）合理消费，文明用餐，适量点餐、取餐，使用公筷公勺，推行分餐制；（六）文明节俭操办婚丧喜庆事宜；（七）文明祭奠，绿色祭扫；（八）其他文明健康生活行为规范。
按项核对政策支持
-/
def check_0e8aec98c0c4_19 : Rule :=
  ⟨"倡导公民文明健康生活，自觉践行下列行为规范：", .support, ["低碳生活，优先选择使用节能、节水、废物再生利用产品，节约水、电、油、气等公共资源", "绿色出行，优先选择乘坐、使用公共交通工具或者骑自行车、步行等", "适度合理包装，减少使用塑料袋、一次性餐具、一次性洗浴用具等一次性用品", "分类投放生活垃圾", "合理消费，文明用餐，适量点餐、取餐，使用公筷公勺，推行分餐制", "文明节俭操办婚丧喜庆事宜", "文明祭奠，绿色祭扫", "其他文明健康生活行为规范"]⟩
theorem rule_0e8aec98c0c4_19 (i : Nat) (e : Evidence) :
    review check_0e8aec98c0c4_19 i e = positive check_0e8aec98c0c4_19.mode ↔
    e.scope check_0e8aec98c0c4_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e8aec98c0c4_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e8aec98c0c4_19 i e
example : tests check_0e8aec98c0c4_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十条（节选）　倡导公民弘扬家庭美德，自觉践行下列行为规范：（一）培育、传承良好家风家训；（二）孝敬父母，尊敬长辈；（三）夫妻和睦，平等相待，勤俭持家；（四）兄弟姐妹友善关爱，相互扶助；（五）关爱未成年人，教育、引导未成年人养成文明行为习惯；（六）邻里友善和睦；（七）其他家庭文明行为规范。
按项核对政策支持
-/
def check_0e8aec98c0c4_20 : Rule :=
  ⟨"倡导公民弘扬家庭美德，自觉践行下列行为规范：", .support, ["培育、传承良好家风家训", "孝敬父母，尊敬长辈", "夫妻和睦，平等相待，勤俭持家", "兄弟姐妹友善关爱，相互扶助", "关爱未成年人，教育、引导未成年人养成文明行为习惯", "邻里友善和睦", "其他家庭文明行为规范"]⟩
theorem rule_0e8aec98c0c4_20 (i : Nat) (e : Evidence) :
    review check_0e8aec98c0c4_20 i e = positive check_0e8aec98c0c4_20.mode ↔
    e.scope check_0e8aec98c0c4_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e8aec98c0c4_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e8aec98c0c4_20 i e
example : tests check_0e8aec98c0c4_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第二十一条（节选）　倡导公民培养良好品德，自觉践行下列行为规范：（一）崇德向善，讲道德、尊道德、守道德；（二）崇尚科学，反对封建迷信，抵制邪教；（三）尊师重教，崇智尚学；（四）热爱劳动，尊重劳动者，珍惜劳动成果；（五）尊崇英雄烈士，尊重道德模范，维护英雄烈士和道德模范的荣誉及形象；（六）信守承诺，诚恳待人；（七）其他良好品德行为规范。
按项核对政策支持
-/
def check_0e8aec98c0c4_21 : Rule :=
  ⟨"倡导公民培养良好品德，自觉践行下列行为规范：", .support, ["崇德向善，讲道德、尊道德、守道德", "崇尚科学，反对封建迷信，抵制邪教", "尊师重教，崇智尚学", "热爱劳动，尊重劳动者，珍惜劳动成果", "尊崇英雄烈士，尊重道德模范，维护英雄烈士和道德模范的荣誉及形象", "信守承诺，诚恳待人", "其他良好品德行为规范"]⟩
theorem rule_0e8aec98c0c4_21 (i : Nat) (e : Evidence) :
    review check_0e8aec98c0c4_21 i e = positive check_0e8aec98c0c4_21.mode ↔
    e.scope check_0e8aec98c0c4_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e8aec98c0c4_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e8aec98c0c4_21 i e
example : tests check_0e8aec98c0c4_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第九条（节选）　业主在物业管理活动中，享有下列权利：（一）依法自行管理物业；（二）按照物业服务合同的约定，接受物业服务人提供的服务；（三）提议召开业主大会会议，并就物业管理的有关事项提出建议；（四）提出制定和修改管理规约和业主大会议事规则的建议；（五）参加业主大会会议，行使投票权；（六）选举业主委员会委员，并享有被选举权；（七）监督业主大会筹备组、业主委员会和物业管理委员会的工作；（八）监督物业服务人履行物业服务合同；（九）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（十）监督专项维修资金的管理和使用；（十一）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_445492ab2ce7_9 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .right, ["依法自行管理物业", "按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约和业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主大会筹备组、业主委员会和物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_445492ab2ce7_9 (i : Nat) (e : Evidence) :
    review check_445492ab2ce7_9 i e = positive check_445492ab2ce7_9.mode ↔
    e.scope check_445492ab2ce7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_445492ab2ce7_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_445492ab2ce7_9 i e
example : tests check_445492ab2ce7_9 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当在确保文化遗产安全的前提下，采取下列措施，推动茶马古道文化遗产活化利用和传承发展：（一）利用数字化平台、博物馆、展示馆、体验馆和景区景点等，宣传、展示、推介茶马古道文化遗产；（二）完善旅游产业体系，规范旅游市场秩序，统筹处理旅游发展和文化遗产保护之间的关系，培育、扶持市场主体打造以茶马古道文化为主题的精品旅游线路；（三）加大新业态培育力度，引导、支持单位和个人依法合理利用茶马古道文化遗产，融合发展文创产品研发、康养休闲、民宿美食、体育赛事等新业态；（四）推动开展以茶马古道文化为主题的音乐、戏剧、文学、影视、书法、美术等文艺创作和展示展演活动。
按项核对办理要求
-/
def check_a6f9c0e63912_14 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门应当在确保文化遗产安全的前提下，采取下列措施，推动茶马古道文化遗产活化利用和传承发展：", .duty, ["利用数字化平台、博物馆、展示馆、体验馆和景区景点等，宣传、展示、推介茶马古道文化遗产", "完善旅游产业体系，规范旅游市场秩序，统筹处理旅游发展和文化遗产保护之间的关系，培育、扶持市场主体打造以茶马古道文化为主题的精品旅游线路", "加大新业态培育力度，引导、支持单位和个人依法合理利用茶马古道文化遗产，融合发展文创产品研发、康养休闲、民宿美食、体育赛事等新业态", "推动开展以茶马古道文化为主题的音乐、戏剧、文学、影视、书法、美术等文艺创作和展示展演活动"]⟩
theorem rule_a6f9c0e63912_14 (i : Nat) (e : Evidence) :
    review check_a6f9c0e63912_14 i e = positive check_a6f9c0e63912_14.mode ↔
    e.scope check_a6f9c0e63912_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a6f9c0e63912_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a6f9c0e63912_14 i e
example : tests check_a6f9c0e63912_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
