import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十五条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：（一）为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的；（二）属于本市的地方性事务，需要用地方性法规加以规范和调整的；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际，需要先行作出规定的。
按项核对地方立法事项
-/
def check_d623301e6458_15 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的", "属于本市的地方性事务，需要用地方性法规加以规范和调整的", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际，需要先行作出规定的"]⟩
theorem rule_d623301e6458_15 (i : Nat) (e : Evidence) :
    review check_d623301e6458_15 i e = positive check_d623301e6458_15.mode ↔
    e.scope check_d623301e6458_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d623301e6458_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d623301e6458_15 i e
example : tests check_d623301e6458_15 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第二十四条（节选）　建筑垃圾处置前应当按照下列规定先行利用：（一）工程渣土和干化处理后的工程泥浆，分类用于土方平衡、场地平整、道路建设、环境治理或烧结制品等；（二）工程垃圾、拆除垃圾和装饰装修垃圾，优先用于生产再生骨料、再生建材、道路材料等。
按项核对办理要求
-/
def check_0404b09ee550_24 : Rule :=
  ⟨"建筑垃圾处置前应当按照下列规定先行利用：", .duty, ["工程渣土和干化处理后的工程泥浆，分类用于土方平衡、场地平整、道路建设、环境治理或烧结制品等", "工程垃圾、拆除垃圾和装饰装修垃圾，优先用于生产再生骨料、再生建材、道路材料等"]⟩
theorem rule_0404b09ee550_24 (i : Nat) (e : Evidence) :
    review check_0404b09ee550_24 i e = positive check_0404b09ee550_24.mode ↔
    e.scope check_0404b09ee550_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0404b09ee550_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0404b09ee550_24 i e
example : tests check_0404b09ee550_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第十五条（节选）　在维护公共场所秩序方面，应当遵守下列文明行为：(一)言行举止得体，不大声喧哗；(二)着装整洁，不袒露身体；(三)等候服务依次排队，不拥挤、不插队，有序礼让；(四)乘坐电梯先下后上，遵守管理规定；(五)控制手机及其他电子设备音量，轻声接打电话和使用语音；(六)不在公共交通工具内进食；(七)其他维护公共场所秩序的文明行为规范。
按项核对办理要求
-/
def check_eeaafe91fb3f_15 : Rule :=
  ⟨"在维护公共场所秩序方面，应当遵守下列文明行为：", .duty, ["言行举止得体，不大声喧哗", "着装整洁，不袒露身体", "等候服务依次排队，不拥挤、不插队，有序礼让", "乘坐电梯先下后上，遵守管理规定", "控制手机及其他电子设备音量，轻声接打电话和使用语音", "不在公共交通工具内进食", "其他维护公共场所秩序的文明行为规范"]⟩
theorem rule_eeaafe91fb3f_15 (i : Nat) (e : Evidence) :
    review check_eeaafe91fb3f_15 i e = positive check_eeaafe91fb3f_15.mode ↔
    e.scope check_eeaafe91fb3f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eeaafe91fb3f_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eeaafe91fb3f_15 i e
example : tests check_eeaafe91fb3f_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十八条（节选）　实行乡村清洁卫生责任人制度，责任人按照下列规定确定：（一）村民的居住地、畜禽养殖棚圈，所有人或者使用人为责任人；（二）农村承包地，承包者或者经营者为责任人；（三）村庄范围内的道路、广场、绿地等公共区域，村民委员会为责任人；（四）集市、农贸市场，管理者为责任人；（五）旅游、餐饮、娱乐等经营场所，经营者或者管理者为责任人；（六）单位的办公和生产经营场所，该单位为责任人；（七）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_e0e6eb9a73f8_18 : Rule :=
  ⟨"实行乡村清洁卫生责任人制度，责任人按照下列规定确定：", .standard, ["村民的居住地、畜禽养殖棚圈，所有人或者使用人为责任人", "农村承包地，承包者或者经营者为责任人", "村庄范围内的道路、广场、绿地等公共区域，村民委员会为责任人", "集市、农贸市场，管理者为责任人", "旅游、餐饮、娱乐等经营场所，经营者或者管理者为责任人", "单位的办公和生产经营场所，该单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_e0e6eb9a73f8_18 (i : Nat) (e : Evidence) :
    review check_e0e6eb9a73f8_18 i e = positive check_e0e6eb9a73f8_18.mode ↔
    e.scope check_e0e6eb9a73f8_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0e6eb9a73f8_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0e6eb9a73f8_18 i e
example : tests check_e0e6eb9a73f8_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
