import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第九条（节选）　农业技术推广体系的主体由省、市(地)、县(市、区)的农业技术推广中心、乡(镇)农业技术推广综合服务站和村农业技术服务组(队)、科技示范户组成。
地方制度、责任单位和适用事项
-/
-- 推广体系的主体类别。第一项取「农业技术推广体系」这类主体或条件，第二项取「农业技术推广中心」这类对应事项。
def listedPair_207bebde888f_9 (scope item : String) : Bool :=
  (["农业技术推广体系"] : List String).contains scope && (["农业技术推广中心", "农业技术推广综合服务站", "村农业技术服务组(队)", "科技示范户"] : List String).contains item
theorem rule_207bebde888f_9 (s i : String) :
    listedPair_207bebde888f_9 s i = true ↔ s ∈ (["农业技术推广体系"] : List String) ∧ i ∈ (["农业技术推广中心", "农业技术推广综合服务站", "村农业技术服务组(队)", "科技示范户"] : List String) := by
  simp only [listedPair_207bebde888f_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_207bebde888f_9 "农业技术推广体系" "农业技术推广中心" = true := by decide
example : listedPair_207bebde888f_9 "农业技术推广体系" "科技示范户" = true := by decide
example : listedPair_207bebde888f_9 "农业技术推广体系" "未列事项" = false := by decide
example : listedPair_207bebde888f_9 "未列对象" "科技示范户" = false := by decide

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十六条（节选）　农业技术推广项目经费，按经费管理渠道下达给农业技术推广单位，并按规定用于生产试验、示范，农业技术推广(开发)，技术培训、宣传，农业技术推广体系建设和仪器设备配备。
地方制度、责任单位和适用事项
-/
-- 依规定使用的经费投向。第一项取「农业技术推广项目经费」这类主体或条件，第二项取「生产试验」这类对应事项。
def listedPair_207bebde888f_26 (scope item : String) : Bool :=
  (["农业技术推广项目经费"] : List String).contains scope && (["生产试验", "示范", "农业技术推广(开发)", "技术培训", "宣传", "农业技术推广体系建设", "仪器设备配备"] : List String).contains item
theorem rule_207bebde888f_26 (s i : String) :
    listedPair_207bebde888f_26 s i = true ↔ s ∈ (["农业技术推广项目经费"] : List String) ∧ i ∈ (["生产试验", "示范", "农业技术推广(开发)", "技术培训", "宣传", "农业技术推广体系建设", "仪器设备配备"] : List String) := by
  simp only [listedPair_207bebde888f_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_207bebde888f_26 "农业技术推广项目经费" "生产试验" = true := by decide
example : listedPair_207bebde888f_26 "农业技术推广项目经费" "仪器设备配备" = true := by decide
example : listedPair_207bebde888f_26 "农业技术推广项目经费" "未列事项" = false := by decide
example : listedPair_207bebde888f_26 "未列对象" "仪器设备配备" = false := by decide

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第六十条（节选）　中国人民解放军驻山东部队代表的选举，应按照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》的规定办理。
地方制度、责任单位和适用事项
-/
-- 地方条文指明的办理依据。第一项取「驻山东部队代表的选举」这类主体或条件，第二项取「中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法」这类对应事项。
def listedPair_1e09e07284c3_60 (scope item : String) : Bool :=
  (["驻山东部队代表的选举"] : List String).contains scope && (["中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法"] : List String).contains item
theorem rule_1e09e07284c3_60 (s i : String) :
    listedPair_1e09e07284c3_60 s i = true ↔ s ∈ (["驻山东部队代表的选举"] : List String) ∧ i ∈ (["中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法"] : List String) := by
  simp only [listedPair_1e09e07284c3_60, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e09e07284c3_60 "驻山东部队代表的选举" "中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法" = true := by decide
example : listedPair_1e09e07284c3_60 "驻山东部队代表的选举" "中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法" = true := by decide
example : listedPair_1e09e07284c3_60 "驻山东部队代表的选举" "未列事项" = false := by decide
example : listedPair_1e09e07284c3_60 "未列对象" "中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法" = false := by decide

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第二条（节选）　国防教育是指通过对公民进行国防知识和国防行为教育，使公民增强国防观念、掌握国防知识、发扬爱国主义精神，自觉履行国防义务。
地方制度、责任单位和适用事项
-/
-- 定义列举的公民教育目标。第一项取「国防教育」这类主体或条件，第二项取「增强国防观念」这类对应事项。
def listedPair_259f87002f4f_2 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["增强国防观念", "掌握国防知识", "发扬爱国主义精神"] : List String).contains item
theorem rule_259f87002f4f_2 (s i : String) :
    listedPair_259f87002f4f_2 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["增强国防观念", "掌握国防知识", "发扬爱国主义精神"] : List String) := by
  simp only [listedPair_259f87002f4f_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_259f87002f4f_2 "国防教育" "增强国防观念" = true := by decide
example : listedPair_259f87002f4f_2 "国防教育" "发扬爱国主义精神" = true := by decide
example : listedPair_259f87002f4f_2 "国防教育" "未列事项" = false := by decide
example : listedPair_259f87002f4f_2 "未列对象" "发扬爱国主义精神" = false := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第十五条（节选）　城市总体规划、县城总体规划确定的规划建设用地范围内的镇、乡和村庄，按照城市总体规划、县城总体规划、控制性详细规划等进行规划管理，不再编制镇规划、乡规划和村庄规划。
地方制度、责任单位和适用事项
-/
-- 限首句城市或县城总体规划确定的建设用地内，依相应规划管理。第一项取「镇」这类主体或条件，第二项取「城市总体规划」这类对应事项。
def listedPair_7633544400d9_15 (scope item : String) : Bool :=
  (["镇", "乡", "村庄"] : List String).contains scope && (["城市总体规划", "县城总体规划", "控制性详细规划"] : List String).contains item
theorem rule_7633544400d9_15 (s i : String) :
    listedPair_7633544400d9_15 s i = true ↔ s ∈ (["镇", "乡", "村庄"] : List String) ∧ i ∈ (["城市总体规划", "县城总体规划", "控制性详细规划"] : List String) := by
  simp only [listedPair_7633544400d9_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7633544400d9_15 "镇" "城市总体规划" = true := by decide
example : listedPair_7633544400d9_15 "村庄" "控制性详细规划" = true := by decide
example : listedPair_7633544400d9_15 "镇" "未列事项" = false := by decide
example : listedPair_7633544400d9_15 "未列对象" "控制性详细规划" = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第十一条（节选）　城市供电、供水、供气、供热、通信等公用基础设施的规划和建设，应当注重开发利用地下空间，采取可靠的防护技术措施，增强防空抗毁能力。
地方制度、责任单位和适用事项
-/
-- 城市公用基础设施应注重开发利用地下空间的阶段。第一项取「供电」这类主体或条件，第二项取「规划」这类对应事项。
def listedPair_ff7f1656ee46_11 (scope item : String) : Bool :=
  (["供电", "供水", "供气", "供热", "通信"] : List String).contains scope && (["规划", "建设"] : List String).contains item
theorem rule_ff7f1656ee46_11 (s i : String) :
    listedPair_ff7f1656ee46_11 s i = true ↔ s ∈ (["供电", "供水", "供气", "供热", "通信"] : List String) ∧ i ∈ (["规划", "建设"] : List String) := by
  simp only [listedPair_ff7f1656ee46_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff7f1656ee46_11 "供电" "规划" = true := by decide
example : listedPair_ff7f1656ee46_11 "通信" "建设" = true := by decide
example : listedPair_ff7f1656ee46_11 "供电" "未列事项" = false := by decide
example : listedPair_ff7f1656ee46_11 "未列对象" "建设" = false := by decide

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第八条（节选）　工会动员和组织职工弘扬劳模精神、劳动精神、工匠精神，积极参加经济建设，努力完成生产任务和工作任务；
地方制度、责任单位和适用事项
-/
-- 动员和组织职工弘扬的精神。第一项取「工会」这类主体或条件，第二项取「劳模精神」这类对应事项。
def listedPair_b99f33e7e036_8 (scope item : String) : Bool :=
  (["工会"] : List String).contains scope && (["劳模精神", "劳动精神", "工匠精神"] : List String).contains item
theorem rule_b99f33e7e036_8 (s i : String) :
    listedPair_b99f33e7e036_8 s i = true ↔ s ∈ (["工会"] : List String) ∧ i ∈ (["劳模精神", "劳动精神", "工匠精神"] : List String) := by
  simp only [listedPair_b99f33e7e036_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b99f33e7e036_8 "工会" "劳模精神" = true := by decide
example : listedPair_b99f33e7e036_8 "工会" "工匠精神" = true := by decide
example : listedPair_b99f33e7e036_8 "工会" "未列事项" = false := by decide
example : listedPair_b99f33e7e036_8 "未列对象" "工匠精神" = false := by decide

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十条（节选）　在鱼、虾、蟹、贝的重要繁殖区和增殖区的幼苗密集期引水、用水时，必须采取防护措施，切实保护幼苗。
地方制度、责任单位和适用事项
-/
-- 在重要繁殖和增殖区幼苗密集期需保护幼苗的活动。第一项取「鱼」这类主体或条件，第二项取「引水」这类对应事项。
def listedPair_18009cbf8e22_30 (scope item : String) : Bool :=
  (["鱼", "虾", "蟹", "贝"] : List String).contains scope && (["引水", "用水"] : List String).contains item
theorem rule_18009cbf8e22_30 (s i : String) :
    listedPair_18009cbf8e22_30 s i = true ↔ s ∈ (["鱼", "虾", "蟹", "贝"] : List String) ∧ i ∈ (["引水", "用水"] : List String) := by
  simp only [listedPair_18009cbf8e22_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_18009cbf8e22_30 "鱼" "引水" = true := by decide
example : listedPair_18009cbf8e22_30 "贝" "用水" = true := by decide
example : listedPair_18009cbf8e22_30 "鱼" "未列事项" = false := by decide
example : listedPair_18009cbf8e22_30 "未列对象" "用水" = false := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三十六条（节选）　生产建设项目在建设过程中发生的水土保持费用，从基本建设投资中列支；
地方制度、责任单位和适用事项
-/
-- 生产建设项目水土保持费用的列支来源。第一项取「建设过程中」这类主体或条件，第二项取「基本建设投资」这类对应事项。
def listedPair_30cb59a90895_36 (scope item : String) : Bool :=
  (["建设过程中"] : List String).contains scope && (["基本建设投资"] : List String).contains item
theorem rule_30cb59a90895_36 (s i : String) :
    listedPair_30cb59a90895_36 s i = true ↔ s ∈ (["建设过程中"] : List String) ∧ i ∈ (["基本建设投资"] : List String) := by
  simp only [listedPair_30cb59a90895_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_30cb59a90895_36 "建设过程中" "基本建设投资" = true := by decide
example : listedPair_30cb59a90895_36 "建设过程中" "基本建设投资" = true := by decide
example : listedPair_30cb59a90895_36 "建设过程中" "未列事项" = false := by decide
example : listedPair_30cb59a90895_36 "未列对象" "基本建设投资" = false := by decide

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第十七条（节选）　水利、交通运输、电力、生态环境、海洋、地质、气象、地震、安全生产、公共卫生、网络安全等各类专项规划，应当符合应急保障的需要，统筹安排应对相应突发事件所必需的物资、设备和基础设施建设。
地方制度、责任单位和适用事项
-/
-- 专项规划统筹安排的应急保障内容。第一项取「水利」这类主体或条件，第二项取「物资」这类对应事项。
def listedPair_b3e14f148fa0_17 (scope item : String) : Bool :=
  (["水利", "交通运输", "电力", "生态环境", "海洋", "地质", "气象", "地震", "安全生产", "公共卫生", "网络安全"] : List String).contains scope && (["物资", "设备", "基础设施建设"] : List String).contains item
theorem rule_b3e14f148fa0_17 (s i : String) :
    listedPair_b3e14f148fa0_17 s i = true ↔ s ∈ (["水利", "交通运输", "电力", "生态环境", "海洋", "地质", "气象", "地震", "安全生产", "公共卫生", "网络安全"] : List String) ∧ i ∈ (["物资", "设备", "基础设施建设"] : List String) := by
  simp only [listedPair_b3e14f148fa0_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b3e14f148fa0_17 "水利" "物资" = true := by decide
example : listedPair_b3e14f148fa0_17 "网络安全" "基础设施建设" = true := by decide
example : listedPair_b3e14f148fa0_17 "水利" "未列事项" = false := by decide
example : listedPair_b3e14f148fa0_17 "未列对象" "基础设施建设" = false := by decide

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第二十二条（节选）　精神卫生医疗机构对精神障碍的诊断，应当以精神健康状况为依据，由精神科执业医师做出。
地方制度、责任单位和适用事项
-/
-- 首句以精神健康状况为依据的诊断须由该类医师作出。第一项取「精神障碍的诊断」这类主体或条件，第二项取「精神科执业医师」这类对应事项。
def listedPair_2ea357cf28ea_22 (scope item : String) : Bool :=
  (["精神障碍的诊断"] : List String).contains scope && (["精神科执业医师"] : List String).contains item
theorem rule_2ea357cf28ea_22 (s i : String) :
    listedPair_2ea357cf28ea_22 s i = true ↔ s ∈ (["精神障碍的诊断"] : List String) ∧ i ∈ (["精神科执业医师"] : List String) := by
  simp only [listedPair_2ea357cf28ea_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2ea357cf28ea_22 "精神障碍的诊断" "精神科执业医师" = true := by decide
example : listedPair_2ea357cf28ea_22 "精神障碍的诊断" "精神科执业医师" = true := by decide
example : listedPair_2ea357cf28ea_22 "精神障碍的诊断" "未列事项" = false := by decide
example : listedPair_2ea357cf28ea_22 "未列对象" "精神科执业医师" = false := by decide

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第五条（节选）　省红十字会在中国红十字会总会指导下，参与同各国红十字会和红新月会的合作，开展与香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，加强与其他省、自治区、直辖市红十字会的协作。
地方制度、责任单位和适用事项
-/
-- 在总会指导下开展交流合作的对方红十字组织所在地区。第一项取「省红十字会」这类主体或条件，第二项取「香港特别行政区」这类对应事项。
def listedPair_4a2b9f1a077d_5 (scope item : String) : Bool :=
  (["省红十字会"] : List String).contains scope && (["香港特别行政区", "澳门特别行政区", "台湾地区"] : List String).contains item
theorem rule_4a2b9f1a077d_5 (s i : String) :
    listedPair_4a2b9f1a077d_5 s i = true ↔ s ∈ (["省红十字会"] : List String) ∧ i ∈ (["香港特别行政区", "澳门特别行政区", "台湾地区"] : List String) := by
  simp only [listedPair_4a2b9f1a077d_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4a2b9f1a077d_5 "省红十字会" "香港特别行政区" = true := by decide
example : listedPair_4a2b9f1a077d_5 "省红十字会" "台湾地区" = true := by decide
example : listedPair_4a2b9f1a077d_5 "省红十字会" "未列事项" = false := by decide
example : listedPair_4a2b9f1a077d_5 "未列对象" "台湾地区" = false := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第一条（节选）　为了鼓励遗体捐献行为，规范遗体捐献工作，发展医学科学事业，造福人类社会，促进社会主义精神文明建设，根据本省实际，指定本条例。
地方制度、责任单位和适用事项
-/
-- 规范捐献工作的立法目的。第一项取「遗体捐献」这类主体或条件，第二项取「发展医学科学事业」这类对应事项。
def listedPair_f5adfa62d31a_1 (scope item : String) : Bool :=
  (["遗体捐献"] : List String).contains scope && (["发展医学科学事业", "造福人类社会", "促进社会主义精神文明建设"] : List String).contains item
theorem rule_f5adfa62d31a_1 (s i : String) :
    listedPair_f5adfa62d31a_1 s i = true ↔ s ∈ (["遗体捐献"] : List String) ∧ i ∈ (["发展医学科学事业", "造福人类社会", "促进社会主义精神文明建设"] : List String) := by
  simp only [listedPair_f5adfa62d31a_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f5adfa62d31a_1 "遗体捐献" "发展医学科学事业" = true := by decide
example : listedPair_f5adfa62d31a_1 "遗体捐献" "促进社会主义精神文明建设" = true := by decide
example : listedPair_f5adfa62d31a_1 "遗体捐献" "未列事项" = false := by decide
example : listedPair_f5adfa62d31a_1 "未列对象" "促进社会主义精神文明建设" = false := by decide

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十条（节选）　西海岸新区应当科学规划军民融合创新示范区的产业发展、科教文化聚集、国防教育基地、军地社会化服务等功能分区，形成全要素、多领域、高效益的军民融合发展格局，建设国际知名海军城。
地方制度、责任单位和适用事项
-/
-- 示范区须科学规划的功能分区。第一项取「西海岸新区」这类主体或条件，第二项取「产业发展」这类对应事项。
def listedPair_6408202c07ad_30 (scope item : String) : Bool :=
  (["西海岸新区"] : List String).contains scope && (["产业发展", "科教文化聚集", "国防教育基地", "军地社会化服务"] : List String).contains item
theorem rule_6408202c07ad_30 (s i : String) :
    listedPair_6408202c07ad_30 s i = true ↔ s ∈ (["西海岸新区"] : List String) ∧ i ∈ (["产业发展", "科教文化聚集", "国防教育基地", "军地社会化服务"] : List String) := by
  simp only [listedPair_6408202c07ad_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6408202c07ad_30 "西海岸新区" "产业发展" = true := by decide
example : listedPair_6408202c07ad_30 "西海岸新区" "军地社会化服务" = true := by decide
example : listedPair_6408202c07ad_30 "西海岸新区" "未列事项" = false := by decide
example : listedPair_6408202c07ad_30 "未列对象" "军地社会化服务" = false := by decide

end LocalLaw.Supplement
