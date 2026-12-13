import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三十四条（节选）　城市公共汽车客运企业应当按照有关标准以及市、县级人民政府交通运输主管部门的要求，在运营站点配置符合以下要求的相关服务设施和运营标识：（一）在规定位置公布线路票价、站点名称和服务时间；（二）在规定位置张贴投诉电话；（三）法律法规规定的其他站点服务设施和运营标识。
按项核对办理要求
-/
def check_5d78b5f33c4b_34 : Rule :=
  ⟨"城市公共汽车客运企业应当按照有关标准以及市、县级人民政府交通运输主管部门的要求，在运营站点配置符合以下要求的相关服务设施和运营标识：", .duty, ["在规定位置公布线路票价、站点名称和服务时间", "在规定位置张贴投诉电话", "法律法规规定的其他站点服务设施和运营标识"]⟩
theorem rule_5d78b5f33c4b_34 (i : Nat) (e : Evidence) :
    review check_5d78b5f33c4b_34 i e = positive check_5d78b5f33c4b_34.mode ↔
    e.scope check_5d78b5f33c4b_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d78b5f33c4b_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d78b5f33c4b_34 i e
example : tests check_5d78b5f33c4b_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第三十二条（节选）　市人民政府应当就下列事项推动本市与邯郸、邢台、唐山、石家庄等市的沟通协调和交流合作：（一）搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设；（二）支持建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动；（三）协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设；（四）推动高等学校、职业学校、科研机构与企业合作开展相关人才培养、技术创新和产业化协作；（五）其他可以依法开展区域协作的事项。
按项核对办理要求
-/
def check_269d24d62c1c_32 : Rule :=
  ⟨"市人民政府应当就下列事项推动本市与邯郸、邢台、唐山、石家庄等市的沟通协调和交流合作：", .duty, ["搭建陶瓷企业交流合作平台，推进陶瓷产品质量、原料、器型、色彩等标准化建设", "支持建立陶瓷产业联盟，研究制定区域性陶瓷产业发展规划，协同开展品牌建设、技艺传承、产业融合、创新发展等活动", "协同开展陶瓷文化研究和传播，支持相关企业、行业协会、博物馆等联合举办陶瓷艺术展、研讨会、技能竞赛等活动，设计打造精品陶瓷文化旅游线路，推动陶瓷文化旅游带建设", "推动高等学校、职业学校、科研机构与企业合作开展相关人才培养、技术创新和产业化协作", "其他可以依法开展区域协作的事项"]⟩
theorem rule_269d24d62c1c_32 (i : Nat) (e : Evidence) :
    review check_269d24d62c1c_32 i e = positive check_269d24d62c1c_32.mode ↔
    e.scope check_269d24d62c1c_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_269d24d62c1c_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_269d24d62c1c_32 i e
example : tests check_269d24d62c1c_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
