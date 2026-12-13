import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三十五条（节选）　公共体育设施管理责任单位按照下列规定确定：（一）政府投资建设的公共体育设施，由政府及其主管部门确定的单位负责；（二）利用体育彩票公益金等资助建设的公共体育设施，由接收单位负责；（三）社会力量投资建设的公共体育设施，由产权人或者其确定的单位负责；（四）捐赠的公共体育设施，由受捐赠单位负责；（五）居民住宅区公共体育设施，按照合同约定或者物业管理法律法规确定。
按项核对办理规定
-/
def check_b5d95046d618_35 : Rule :=
  ⟨"公共体育设施管理责任单位按照下列规定确定：", .standard, ["政府投资建设的公共体育设施，由政府及其主管部门确定的单位负责", "利用体育彩票公益金等资助建设的公共体育设施，由接收单位负责", "社会力量投资建设的公共体育设施，由产权人或者其确定的单位负责", "捐赠的公共体育设施，由受捐赠单位负责", "居民住宅区公共体育设施，按照合同约定或者物业管理法律法规确定"]⟩
theorem rule_b5d95046d618_35 (i : Nat) (e : Evidence) :
    review check_b5d95046d618_35 i e = positive check_b5d95046d618_35.mode ↔
    e.scope check_b5d95046d618_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5d95046d618_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b5d95046d618_35 i e
example : tests check_b5d95046d618_35 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十九条（节选）　各行业主管部门按照下列规定履行扬尘污染防治监管职责：（一）水行政主管部门负责水利工程等方面的扬尘污染防治监管工作；（二）交通运输主管部门负责交通运输行业、交通基础设施建设以及国道、省道、县乡公路的扬尘污染防治监管工作并协调高速公路扬尘污染防治工作；（三）城市管理（综合行政执法）主管部门负责城市道路以及城区环境卫生保洁范围内扬尘污染防治监管工作；（四）住房城乡建设主管部门负责房屋建筑工程的建设以及组织实施的市政工程施工扬尘污染防治监管工作。
按项核对办理规定
-/
def check_f51297b3b9c9_39 : Rule :=
  ⟨"各行业主管部门按照下列规定履行扬尘污染防治监管职责：", .standard, ["水行政主管部门负责水利工程等方面的扬尘污染防治监管工作", "交通运输主管部门负责交通运输行业、交通基础设施建设以及国道、省道、县乡公路的扬尘污染防治监管工作并协调高速公路扬尘污染防治工作", "城市管理（综合行政执法）主管部门负责城市道路以及城区环境卫生保洁范围内扬尘污染防治监管工作", "住房城乡建设主管部门负责房屋建筑工程的建设以及组织实施的市政工程施工扬尘污染防治监管工作"]⟩
theorem rule_f51297b3b9c9_39 (i : Nat) (e : Evidence) :
    review check_f51297b3b9c9_39 i e = positive check_f51297b3b9c9_39.mode ↔
    e.scope check_f51297b3b9c9_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f51297b3b9c9_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f51297b3b9c9_39 i e
example : tests check_f51297b3b9c9_39 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十八条（节选）　市、大运河沿线县（市、区）人民政府及其有关部门应当在符合国土空间规划、生态环境保护、岸线保护和利用要求以及大运河文化遗产保护规划的前提下，坚持以保护为基础，推动下列文化遗产活化利用活动：（一）依托聊城水上古城、临清中洲古城、临清运河钞关片区、张秋运河古镇、七级运河古街等，开展遗产标识展示、专题展览、文化体验等传承活动；（二）开发运河古城游、非物质文化遗产体验游等特色旅游产品以及精品线路，培育文化休闲、生态观光、康养度假等文旅融合新业态；（三）合理利用沿线的会馆、码头、古闸、历史建筑等特色资源，发展文化创意、数字文旅、传统工艺美术等产业，打造具有聊城辨识度的文化产业集群；（四）将大运河文化符号、非物质文化遗产元素融入城市公共空间、交通设施、景观建设；（五）研究探索适宜河段的水上观光旅游路线，推动沿运码头与绿道、公路等交通体系相衔接；（六）其他有利于大运河文化遗产价值传播和可持续利用的活动。
按项核对办理要求
-/
def check_3f97e241c666_18 : Rule :=
  ⟨"市、大运河沿线县（市、区）人民政府及其有关部门应当在符合国土空间规划、生态环境保护、岸线保护和利用要求以及大运河文化遗产保护规划的前提下，坚持以保护为基础，推动下列文化遗产活化利用活动：", .duty, ["依托聊城水上古城、临清中洲古城、临清运河钞关片区、张秋运河古镇、七级运河古街等，开展遗产标识展示、专题展览、文化体验等传承活动", "开发运河古城游、非物质文化遗产体验游等特色旅游产品以及精品线路，培育文化休闲、生态观光、康养度假等文旅融合新业态", "合理利用沿线的会馆、码头、古闸、历史建筑等特色资源，发展文化创意、数字文旅、传统工艺美术等产业，打造具有聊城辨识度的文化产业集群", "将大运河文化符号、非物质文化遗产元素融入城市公共空间、交通设施、景观建设", "研究探索适宜河段的水上观光旅游路线，推动沿运码头与绿道、公路等交通体系相衔接", "其他有利于大运河文化遗产价值传播和可持续利用的活动"]⟩
theorem rule_3f97e241c666_18 (i : Nat) (e : Evidence) :
    review check_3f97e241c666_18 i e = positive check_3f97e241c666_18.mode ↔
    e.scope check_3f97e241c666_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f97e241c666_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f97e241c666_18 i e
example : tests check_3f97e241c666_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
