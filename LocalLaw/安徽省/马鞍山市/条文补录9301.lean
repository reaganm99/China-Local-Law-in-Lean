import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第十二条（节选）　健康影响评估根据重大政策和重大工程项目对健康的影响程度，按照下列规定作出评估结果，出具健康影响评估报告：（一）不存在不良健康影响或者不良健康影响显著轻微的，通过健康影响评估；（二）存在轻微不良健康影响但未达到重大不良健康影响的，提出改进意见；（三）存在重大不良健康影响的，提出改进、暂缓决策或者暂缓实施等意见。
按项核对办理规定
-/
def check_7ec458a6a509_12 : Rule :=
  ⟨"健康影响评估根据重大政策和重大工程项目对健康的影响程度，按照下列规定作出评估结果，出具健康影响评估报告：", .standard, ["不存在不良健康影响或者不良健康影响显著轻微的，通过健康影响评估", "存在轻微不良健康影响但未达到重大不良健康影响的，提出改进意见", "存在重大不良健康影响的，提出改进、暂缓决策或者暂缓实施等意见"]⟩
theorem rule_7ec458a6a509_12 (i : Nat) (e : Evidence) :
    review check_7ec458a6a509_12 i e = positive check_7ec458a6a509_12.mode ↔
    e.scope check_7ec458a6a509_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec458a6a509_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ec458a6a509_12 i e
example : tests check_7ec458a6a509_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第十七条（节选）　市、县（区）人民政府应当制定具体保护措施对下列文物实行保护管理：（一）以凌家滩遗址、和县猿人遗址为代表的古遗址；（二）以李白墓、朱然家族墓地、洞阳东吴墓为代表的古墓葬；（三）以陋室、镇淮楼、黄山塔、叶家桥、江淮桥、济美坊为代表的古建筑；（四）以西梁山纪念地、濮塘烈士陵园为代表的革命文物；（五）以马钢9号高炉为代表的工业遗产物质遗存；（六）以采石太白楼、含山古昭关、和县霸王祠、当涂金柱塔为代表的长江文化景观；（七）需要重点保护的其他文物。
按项核对办理要求
-/
def check_ca0e308ea003_17 : Rule :=
  ⟨"市、县（区）人民政府应当制定具体保护措施对下列文物实行保护管理：", .duty, ["以凌家滩遗址、和县猿人遗址为代表的古遗址", "以李白墓、朱然家族墓地、洞阳东吴墓为代表的古墓葬", "以陋室、镇淮楼、黄山塔、叶家桥、江淮桥、济美坊为代表的古建筑", "以西梁山纪念地、濮塘烈士陵园为代表的革命文物", "以马钢9号高炉为代表的工业遗产物质遗存", "以采石太白楼、含山古昭关、和县霸王祠、当涂金柱塔为代表的长江文化景观", "需要重点保护的其他文物"]⟩
theorem rule_ca0e308ea003_17 (i : Nat) (e : Evidence) :
    review check_ca0e308ea003_17 i e = positive check_ca0e308ea003_17.mode ↔
    e.scope check_ca0e308ea003_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca0e308ea003_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca0e308ea003_17 i e
example : tests check_ca0e308ea003_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十九条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物可直接交售给再生资源回收经营者，或者投放至可回收物收集容器。（二）有害垃圾、厨余垃圾、其他垃圾分别投放至相应的垃圾收集容器，厨余垃圾沥水后投放。（三）废旧家具等大件废弃物品单独投放在指定的回收点或者预约上门收运。
按项核对办理要求
-/
def check_4bf8addc7eae_19 : Rule :=
  ⟨"生活垃圾分类投放应当符合以下规定：", .duty, ["可回收物可直接交售给再生资源回收经营者，或者投放至可回收物收集容器", "有害垃圾、厨余垃圾、其他垃圾分别投放至相应的垃圾收集容器，厨余垃圾沥水后投放", "废旧家具等大件废弃物品单独投放在指定的回收点或者预约上门收运"]⟩
theorem rule_4bf8addc7eae_19 (i : Nat) (e : Evidence) :
    review check_4bf8addc7eae_19 i e = positive check_4bf8addc7eae_19.mode ↔
    e.scope check_4bf8addc7eae_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bf8addc7eae_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4bf8addc7eae_19 i e
example : tests check_4bf8addc7eae_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十四条（节选）　生活垃圾分类收集容器的配置，应当遵守下列规定：（一）新建、改建、扩建住宅区的生活垃圾分类公用收集容器，由建设单位负责配置。（二）单位的生活垃圾分类收集容器，由本单位负责配置。（三）公共场所的生活垃圾分类收集容器，由管理单位负责配置。（四）已建成住宅小区的生活垃圾分类公用收集容器，首次由街道办事处、乡（镇）人民政府负责配置，更新维护由生活垃圾分类投放管理责任人负责。（五）农村地区的生活垃圾分类公用收集容器，由街道办事处、乡（镇）人民政府负责配置。
按项核对办理要求
-/
def check_4bf8addc7eae_24 : Rule :=
  ⟨"生活垃圾分类收集容器的配置，应当遵守下列规定：", .duty, ["新建、改建、扩建住宅区的生活垃圾分类公用收集容器，由建设单位负责配置", "单位的生活垃圾分类收集容器，由本单位负责配置", "公共场所的生活垃圾分类收集容器，由管理单位负责配置", "已建成住宅小区的生活垃圾分类公用收集容器，首次由街道办事处、乡（镇）人民政府负责配置，更新维护由生活垃圾分类投放管理责任人负责", "农村地区的生活垃圾分类公用收集容器，由街道办事处、乡（镇）人民政府负责配置"]⟩
theorem rule_4bf8addc7eae_24 (i : Nat) (e : Evidence) :
    review check_4bf8addc7eae_24 i e = positive check_4bf8addc7eae_24.mode ↔
    e.scope check_4bf8addc7eae_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bf8addc7eae_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4bf8addc7eae_24 i e
example : tests check_4bf8addc7eae_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
