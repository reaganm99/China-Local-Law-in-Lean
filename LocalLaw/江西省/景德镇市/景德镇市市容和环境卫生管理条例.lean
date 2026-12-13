import Std

/- 《景德镇市市容和环境卫生管理条例》
景德镇市人民代表大会常务委员会 · 索引公布日 2024-08-05，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市市容和环境卫生管理条例»

/- 原文
第八条　辖区责任包括下列内容：
（一）保持市容整洁，无违反规定实施搭建、停车、设摊、张贴、涂写、刻画、吊挂、堆放等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）保持绿地整洁，无污物杂物；
（四）保持水域水体清洁，水面无漂浮物聚集；
（五）按照规定设置环境卫生设施，并保持其整洁、完好；
（六）本条例规定的其他市容和环境卫生责任。
-/

/- 责任区绿地和水域保洁。绿地应无污物杂物，水域应保持清洁且水面无漂浮物聚集。 -/
def greenAndWaterAreaDuties (greenAreasFreeOfDebris waterCleanWithoutFloatingAccumulation : Bool) : Bool :=
  greenAreasFreeOfDebris && waterCleanWithoutFloatingAccumulation

theorem greenAndWaterAreaDutiesRequiresBoth (greenAreasFreeOfDebris waterCleanWithoutFloatingAccumulation : Bool)
    (h : greenAndWaterAreaDuties greenAreasFreeOfDebris waterCleanWithoutFloatingAccumulation = true) : greenAreasFreeOfDebris = true ∧ waterCleanWithoutFloatingAccumulation = true := by
  exact Bool.and_eq_true_iff.mp h

example : greenAndWaterAreaDuties true true = true := by decide
example : greenAndWaterAreaDuties true false = false := by decide

/- 原文
第三十五条　从事生活垃圾分类收集、运输的单位，应当执行行业规范和操作规程，并遵守下列规定：
（一）配备符合要求的专用运输工具和人员，运输工具按照国家和本省有关规定保持密闭、整洁、完好，有符合国家标准的标志；
（二）不得将已分类投放的生活垃圾混合收集、运输；
（三）按照规定的时间、路线和要求将分类后的生活垃圾运送至指定的场所，保持生活垃圾收集设施和周边环境干净整洁，运输过程中不得随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液；
（四）向社会公开服务电话，按照约定时间或者采取预约方式收集可回收物和有害垃圾，每天定时收集、运输厨余垃圾和其他垃圾，做到日产日清；
（五）建立健全台账管理制度，记录生活垃圾来源、类别、数量和去向等信息；
（六）制定生活垃圾污染突发事件应急预案，应对设施故障、事故等突发事件，并按照国家和本省有关规定及时向所在地人民政府或者有关部门报备；
（七）从事有害垃圾经营活动的，应当具有危险废物经营许可证，法律、行政法规另有规定的除外。
-/

/- 第四、五项公开与台账程序。分类收集运输单位应公开服务电话，建立台账记录垃圾来源、类别、数量和去向。 -/
def wasteOperatorDisclosureAndRecords (publicServicePhone ledgerWithSourceCategoryQuantityDestination : Bool) : Bool :=
  publicServicePhone && ledgerWithSourceCategoryQuantityDestination

theorem wasteOperatorDisclosureAndRecordsRequiresBoth (publicServicePhone ledgerWithSourceCategoryQuantityDestination : Bool)
    (h : wasteOperatorDisclosureAndRecords publicServicePhone ledgerWithSourceCategoryQuantityDestination = true) : publicServicePhone = true ∧ ledgerWithSourceCategoryQuantityDestination = true := by
  exact Bool.and_eq_true_iff.mp h

example : wasteOperatorDisclosureAndRecords true true = true := by decide
example : wasteOperatorDisclosureAndRecords true false = false := by decide

end LocalLaw.«江西省».«景德镇市».«景德镇市市容和环境卫生管理条例»
