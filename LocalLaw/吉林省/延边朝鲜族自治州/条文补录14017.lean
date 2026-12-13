import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第十一条（节选）　公民应当热爱祖国，自觉遵守下列规定：（一）维护国家的安全、荣誉和利益；（二）维护各民族平等团结互助和谐关系；（三）尊重和爱护国旗、国徽和国歌，升国旗、奏唱国歌时肃立行礼，不得侮辱国旗、国徽和国歌；（四）其他相关规定。
按项核对办理要求
-/
def check_79ab1049284c_11 : Rule :=
  ⟨"公民应当热爱祖国，自觉遵守下列规定：", .duty, ["维护国家的安全、荣誉和利益", "维护各民族平等团结互助和谐关系", "尊重和爱护国旗、国徽和国歌，升国旗、奏唱国歌时肃立行礼，不得侮辱国旗、国徽和国歌", "其他相关规定"]⟩
theorem rule_79ab1049284c_11 (i : Nat) (e : Evidence) :
    review check_79ab1049284c_11 i e = positive check_79ab1049284c_11.mode ↔
    e.scope check_79ab1049284c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79ab1049284c_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79ab1049284c_11 i e
example : tests check_79ab1049284c_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第十八条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统，尊重英雄烈士和历史文化名人；（二）遵守中国公民出国(境)旅游文明行为指南，自觉维护国家形象；（三）爱护文物古迹、风景名胜、旅游设施；（四）服从景区、景点工作人员引导和管理；（五）其他相关规定。
按项核对办理要求
-/
def check_79ab1049284c_18 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .duty, ["尊重当地风俗习惯、文化传统，尊重英雄烈士和历史文化名人", "遵守中国公民出国(境)旅游文明行为指南，自觉维护国家形象", "爱护文物古迹、风景名胜、旅游设施", "服从景区、景点工作人员引导和管理", "其他相关规定"]⟩
theorem rule_79ab1049284c_18 (i : Nat) (e : Evidence) :
    review check_79ab1049284c_18 i e = positive check_79ab1049284c_18.mode ↔
    e.scope check_79ab1049284c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79ab1049284c_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79ab1049284c_18 i e
example : tests check_79ab1049284c_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十三条（节选）　州、县（市）人民政府及有关行政主管部门应当科学规划、合理布局和建设下列公共服务设施：（一）道路、桥梁、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；（三）盲道、坡道、电梯等无障碍设施；（四）商场、超市、农贸市场、集贸市场等生活设施；（五）公共厕所、垃圾筒、垃圾存放清运站、污水收集处理站（厂）等环卫设施；（六）体育场（馆）、图书馆、文化馆（站）、影剧院等公共文化设施；（七）公园、广场等休闲娱乐设施；（八）居住小区、街道、楼宇、门牌等地名指示设施；（九）广告栏、宣传栏等广告宣传设施；（十）其他与文明行为促进工作有关的设施。
按项核对办理要求
-/
def check_79ab1049284c_33 : Rule :=
  ⟨"州、县（市）人民政府及有关行政主管部门应当科学规划、合理布局和建设下列公共服务设施：", .duty, ["道路、桥梁、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施", "商场、超市、农贸市场、集贸市场等生活设施", "公共厕所、垃圾筒、垃圾存放清运站、污水收集处理站（厂）等环卫设施", "体育场（馆）、图书馆、文化馆（站）、影剧院等公共文化设施", "公园、广场等休闲娱乐设施", "居住小区、街道、楼宇、门牌等地名指示设施", "广告栏、宣传栏等广告宣传设施", "其他与文明行为促进工作有关的设施"]⟩
theorem rule_79ab1049284c_33 (i : Nat) (e : Evidence) :
    review check_79ab1049284c_33 i e = positive check_79ab1049284c_33.mode ↔
    e.scope check_79ab1049284c_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79ab1049284c_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79ab1049284c_33 i e
example : tests check_79ab1049284c_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
