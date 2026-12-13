import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第五条（节选）　城市市区和县城内的下列场所禁止吸烟：（一）医疗、保健机构的挂号室、候诊室、诊疗室、病房、走廊；（二）托儿所、幼儿园；（三）各类学校的室内教学场所；（四）会堂、会议室（厅）；（五）影剧院、音乐厅、录像厅（室）、歌舞厅、宾馆的大厅、电子游艺厅，体育馆、博物馆、展览馆、美术馆、图书馆、档案馆、科技馆、文化宫、少年宫等的公共活动区域；（六）公共交通运输工具内及车站、机场的候车（机）室、售票厅（室）；（七）商业、金融业、邮电业的营业场所；（八）市人民政府确定的其它禁止吸烟的公共场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_454495fa6375_5 : Rule :=
  ⟨"城市市区和县城内的下列场所禁止吸烟：", .prohibited, ["医疗、保健机构的挂号室、候诊室、诊疗室、病房、走廊", "托儿所、幼儿园", "各类学校的室内教学场所", "会堂、会议室（厅）", "影剧院、音乐厅、录像厅（室）、歌舞厅、宾馆的大厅、电子游艺厅，体育馆、博物馆、展览馆、美术馆、图书馆、档案馆、科技馆、文化宫、少年宫等的公共活动区域", "公共交通运输工具内及车站、机场的候车（机）室、售票厅（室）", "商业、金融业、邮电业的营业场所", "市人民政府确定的其它禁止吸烟的公共场所"]⟩
theorem rule_454495fa6375_5 (e : Evidence) :
    confirmed check_454495fa6375_5 e = true ↔ e.sameCase = true ∧ e.common check_454495fa6375_5.head = .yes ∧
      (∃ s ∈ check_454495fa6375_5.items, matched check_454495fa6375_5 e s = true) ∧
      (requiresAll check_454495fa6375_5.mode = true → ∀ s ∈ check_454495fa6375_5.items, accounted check_454495fa6375_5 e s = true) :=
  confirmed_iff check_454495fa6375_5 e
set_option maxRecDepth 4096 in
example : tests check_454495fa6375_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第十一条（节选）　对报送备案的规范性文件，主要审查是否存在下列情形：(一)超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务；(二)同法律、行政法规、本省和本市制定的地方性法规相抵触；(三)同上级或者本级人民代表大会及其常务委员会的决议、决定等规范性文件相抵触；(四)同级规范性文件之间对同一事项的规定不一致；(五)违反法定程序制定；（六）其他应当予以修改或者撤销的不适当情形。
连续编号分项核对·列举事项的分项归属
-/
def check_70986d3f0121_11 : Rule :=
  ⟨"对报送备案的规范性文件，主要审查是否存在下列情形：", .candidate, ["超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务", "同法律、行政法规、本省和本市制定的地方性法规相抵触", "同上级或者本级人民代表大会及其常务委员会的决议、决定等规范性文件相抵触", "同级规范性文件之间对同一事项的规定不一致", "违反法定程序制定", "其他应当予以修改或者撤销的不适当情形"]⟩
theorem rule_70986d3f0121_11 (e : Evidence) :
    confirmed check_70986d3f0121_11 e = true ↔ e.sameCase = true ∧ e.common check_70986d3f0121_11.head = .yes ∧
      (∃ s ∈ check_70986d3f0121_11.items, matched check_70986d3f0121_11 e s = true) ∧
      (requiresAll check_70986d3f0121_11.mode = true → ∀ s ∈ check_70986d3f0121_11.items, accounted check_70986d3f0121_11 e s = true) :=
  confirmed_iff check_70986d3f0121_11 e
set_option maxRecDepth 4096 in
example : tests check_70986d3f0121_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第三十八条（节选）　在市、县（市）、镇规划区内进行建设，涉及划拨、出让土地或涉及用地使用性质、范围、开发强度调整的，除下列情形以外的应办理建设用地规划许可证：（一）在以划拨方式取得的现状土地上不改变原有使用性质进行改建、扩建的；（二）在以出让方式取得的土地上不改变原规划条件进行改建的；（三）以转让方式取得土地，建设内容未发生变更的。
连续编号分项核对·列举事项的分项归属
-/
def check_c9f8eb2faa87_38 : Rule :=
  ⟨"在市、县（市）、镇规划区内进行建设，涉及划拨、出让土地或涉及用地使用性质、范围、开发强度调整的，除下列情形以外的应办理建设用地规划许可证：", .candidate, ["在以划拨方式取得的现状土地上不改变原有使用性质进行改建、扩建的", "在以出让方式取得的土地上不改变原规划条件进行改建的", "以转让方式取得土地，建设内容未发生变更的"]⟩
theorem rule_c9f8eb2faa87_38 (e : Evidence) :
    confirmed check_c9f8eb2faa87_38 e = true ↔ e.sameCase = true ∧ e.common check_c9f8eb2faa87_38.head = .yes ∧
      (∃ s ∈ check_c9f8eb2faa87_38.items, matched check_c9f8eb2faa87_38 e s = true) ∧
      (requiresAll check_c9f8eb2faa87_38.mode = true → ∀ s ∈ check_c9f8eb2faa87_38.items, accounted check_c9f8eb2faa87_38 e s = true) :=
  confirmed_iff check_c9f8eb2faa87_38 e
set_option maxRecDepth 4096 in
example : tests check_c9f8eb2faa87_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十一条（节选）　本市倡导下列文明健康、绿色环保的生活方式:(一)保持个人卫生、室内经常通风、不随地吐痰、不乱扔垃圾、公共场所不吸烟,科学佩戴口罩、保持社交距离、注重咳嗽礼仪,使用公筷、实施分餐;(二)主动学习健康知识,培养文明健康生活方式,注重合理膳食、坚持适量运动、保证充足睡眠,戒烟限酒、心态平和、积极乐观,定期参加体检、及时有序就医;(三)维护公共秩序和公共场所卫生,定期开展卫生大扫除,搞好单位、家居卫生,绿化美化环境,参与消除病媒生物活动;(四)开展生活垃圾分类,践行简约适度生活,绿色低碳出行,减少使用一次性餐具和塑料制品;(五)尊重自然、顺应自然、保护自然,倡导低碳、循环、可持续的生产生活方式,不食用野生动物,不购买野生动物制品,做生态环境的保护者、建设者。
连续编号分项核对·列举事项的分项归属
-/
def check_b79d3df4ead1_21 : Rule :=
  ⟨"本市倡导下列文明健康、绿色环保的生活方式:", .candidate, ["保持个人卫生、室内经常通风、不随地吐痰、不乱扔垃圾、公共场所不吸烟,科学佩戴口罩、保持社交距离、注重咳嗽礼仪,使用公筷、实施分餐", "主动学习健康知识,培养文明健康生活方式,注重合理膳食、坚持适量运动、保证充足睡眠,戒烟限酒、心态平和、积极乐观,定期参加体检、及时有序就医", "维护公共秩序和公共场所卫生,定期开展卫生大扫除,搞好单位、家居卫生,绿化美化环境,参与消除病媒生物活动", "开展生活垃圾分类,践行简约适度生活,绿色低碳出行,减少使用一次性餐具和塑料制品", "尊重自然、顺应自然、保护自然,倡导低碳、循环、可持续的生产生活方式,不食用野生动物,不购买野生动物制品,做生态环境的保护者、建设者"]⟩
theorem rule_b79d3df4ead1_21 (e : Evidence) :
    confirmed check_b79d3df4ead1_21 e = true ↔ e.sameCase = true ∧ e.common check_b79d3df4ead1_21.head = .yes ∧
      (∃ s ∈ check_b79d3df4ead1_21.items, matched check_b79d3df4ead1_21 e s = true) ∧
      (requiresAll check_b79d3df4ead1_21.mode = true → ∀ s ∈ check_b79d3df4ead1_21.items, accounted check_b79d3df4ead1_21 e s = true) :=
  confirmed_iff check_b79d3df4ead1_21 e
set_option maxRecDepth 4096 in
example : tests check_b79d3df4ead1_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二十八条（节选）　生活垃圾分类投放应当遵守下列规定:（一）按照生活垃圾分类管理责任人公示的地点分类投放生活垃圾，不得随意倾倒、抛撒、焚烧或者堆放生活垃圾；（二）可回收物、有害垃圾、厨余垃圾、其他垃圾分别投入标有相应标识的收集容器；（三）厨余垃圾不得混入废餐具、塑料、饮料瓶罐、废纸、废金属等不利于后续处理的杂质；（四）体积大、整体性强或者需要拆分再处理的废弃家具、家电等大件垃圾，应当预约再生资源回收经营者或者生活垃圾分类收集单位回收，或者投放至指定的回收点；（五）居民在装饰装修过程中产生的建筑垃圾，按照管理责任人规定的地点和要求单独堆放，并向管理责任人申报，不得混入普通生活垃圾；（六）不得将危险废物、医疗废物、工业废物、农业生产废物、建筑垃圾、园林绿化垃圾、动物尸骸等混入生活垃圾进行投放；（七）法律、法规和规章规定的其他要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_675c1008128c_28 : Rule :=
  ⟨"生活垃圾分类投放应当遵守下列规定:", .duty, ["按照生活垃圾分类管理责任人公示的地点分类投放生活垃圾，不得随意倾倒、抛撒、焚烧或者堆放生活垃圾", "可回收物、有害垃圾、厨余垃圾、其他垃圾分别投入标有相应标识的收集容器", "厨余垃圾不得混入废餐具、塑料、饮料瓶罐、废纸、废金属等不利于后续处理的杂质", "体积大、整体性强或者需要拆分再处理的废弃家具、家电等大件垃圾，应当预约再生资源回收经营者或者生活垃圾分类收集单位回收，或者投放至指定的回收点", "居民在装饰装修过程中产生的建筑垃圾，按照管理责任人规定的地点和要求单独堆放，并向管理责任人申报，不得混入普通生活垃圾", "不得将危险废物、医疗废物、工业废物、农业生产废物、建筑垃圾、园林绿化垃圾、动物尸骸等混入生活垃圾进行投放", "法律、法规和规章规定的其他要求"]⟩
theorem rule_675c1008128c_28 (e : Evidence) :
    confirmed check_675c1008128c_28 e = true ↔ e.sameCase = true ∧ e.common check_675c1008128c_28.head = .yes ∧
      (∃ s ∈ check_675c1008128c_28.items, matched check_675c1008128c_28 e s = true) ∧
      (requiresAll check_675c1008128c_28.mode = true → ∀ s ∈ check_675c1008128c_28.items, accounted check_675c1008128c_28 e s = true) :=
  confirmed_iff check_675c1008128c_28 e
set_option maxRecDepth 4096 in
example : tests check_675c1008128c_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第四十五条（节选）　相关行政主管部门履行下列职责:（一）再生资源回收主管部门负责生活垃圾中可回收物回收的监管，制定可回收物回收规范；（二）商务主管部门负责积极推广净菜上市；（三）住房和城乡建设主管部门负责配合垃圾分类主管部门对物业服务企业实施生活垃圾分类与减量工作的指导；（四）生态环境主管部门负责对生活垃圾污染环境的防治工作实施监督管理；（五）发展和改革部门负责将生活垃圾分类处理设施建设纳入国民经济和社会发展规划，研究制定和完善生活垃圾分类处理相关政策；（六）财政部门负责生活垃圾分类与减量涉及政府支出责任的经费保障；（七）文化旅游主管部门负责生活垃圾分类的公益宣传，引导媒体普及生活垃圾分类常识；（八）公安部门负责生活垃圾运输车辆道路交通安全管理，依法查处利用生活垃圾加工食用油脂危害环境与人身健康等犯罪行为；（九）其他相关行政主管部门按照职责做好生活垃圾分类管理工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_675c1008128c_45 : Rule :=
  ⟨"相关行政主管部门履行下列职责:", .role, ["再生资源回收主管部门负责生活垃圾中可回收物回收的监管，制定可回收物回收规范", "商务主管部门负责积极推广净菜上市", "住房和城乡建设主管部门负责配合垃圾分类主管部门对物业服务企业实施生活垃圾分类与减量工作的指导", "生态环境主管部门负责对生活垃圾污染环境的防治工作实施监督管理", "发展和改革部门负责将生活垃圾分类处理设施建设纳入国民经济和社会发展规划，研究制定和完善生活垃圾分类处理相关政策", "财政部门负责生活垃圾分类与减量涉及政府支出责任的经费保障", "文化旅游主管部门负责生活垃圾分类的公益宣传，引导媒体普及生活垃圾分类常识", "公安部门负责生活垃圾运输车辆道路交通安全管理，依法查处利用生活垃圾加工食用油脂危害环境与人身健康等犯罪行为", "其他相关行政主管部门按照职责做好生活垃圾分类管理工作"]⟩
theorem rule_675c1008128c_45 (e : Evidence) :
    confirmed check_675c1008128c_45 e = true ↔ e.sameCase = true ∧ e.common check_675c1008128c_45.head = .yes ∧
      (∃ s ∈ check_675c1008128c_45.items, matched check_675c1008128c_45 e s = true) ∧
      (requiresAll check_675c1008128c_45.mode = true → ∀ s ∈ check_675c1008128c_45.items, accounted check_675c1008128c_45 e s = true) :=
  confirmed_iff check_675c1008128c_45 e
set_option maxRecDepth 4096 in
example : tests check_675c1008128c_45 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十六条（节选）　轨道交通控制保护区按下列范围设定：（一）地下车站和隧道结构外边线外侧五十米内；（二）地面车站和高架车站、线路轨道结构以及车辆基地用地范围外边线外侧三十米内；（三）出入口、通风亭、冷却塔、变电所、控制中心等建筑物、构筑物结构外边线外侧十米内；（四）过湖、过河等水域的隧道及桥梁结构外边线外侧一百米内。
连续编号分项核对·列举事项的分项归属
-/
def check_a4c2352d23d0_26 : Rule :=
  ⟨"轨道交通控制保护区按下列范围设定：", .candidate, ["地下车站和隧道结构外边线外侧五十米内", "地面车站和高架车站、线路轨道结构以及车辆基地用地范围外边线外侧三十米内", "出入口、通风亭、冷却塔、变电所、控制中心等建筑物、构筑物结构外边线外侧十米内", "过湖、过河等水域的隧道及桥梁结构外边线外侧一百米内"]⟩
theorem rule_a4c2352d23d0_26 (e : Evidence) :
    confirmed check_a4c2352d23d0_26 e = true ↔ e.sameCase = true ∧ e.common check_a4c2352d23d0_26.head = .yes ∧
      (∃ s ∈ check_a4c2352d23d0_26.items, matched check_a4c2352d23d0_26 e s = true) ∧
      (requiresAll check_a4c2352d23d0_26.mode = true → ∀ s ∈ check_a4c2352d23d0_26.items, accounted check_a4c2352d23d0_26 e s = true) :=
  confirmed_iff check_a4c2352d23d0_26 e
set_option maxRecDepth 4096 in
example : tests check_a4c2352d23d0_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十七条（节选）　轨道交通重点保护区按下列范围设定：（一）地下车站和隧道结构外边线外侧五米内；（二）高架车站及高架线路工程结构水平投影外侧三米内；（三）地面车站及地面线路路堤或者路堑外边线外侧三米内；（四）出入口、通风亭、冷却塔、变电所、控制中心等建筑物、构筑物外边线和车辆段、停车场用地范围外侧三米内；（五）过湖、过河等水域的隧道及桥梁结构外边线外侧五十米内。
连续编号分项核对·列举事项的分项归属
-/
def check_a4c2352d23d0_27 : Rule :=
  ⟨"轨道交通重点保护区按下列范围设定：", .candidate, ["地下车站和隧道结构外边线外侧五米内", "高架车站及高架线路工程结构水平投影外侧三米内", "地面车站及地面线路路堤或者路堑外边线外侧三米内", "出入口、通风亭、冷却塔、变电所、控制中心等建筑物、构筑物外边线和车辆段、停车场用地范围外侧三米内", "过湖、过河等水域的隧道及桥梁结构外边线外侧五十米内"]⟩
theorem rule_a4c2352d23d0_27 (e : Evidence) :
    confirmed check_a4c2352d23d0_27 e = true ↔ e.sameCase = true ∧ e.common check_a4c2352d23d0_27.head = .yes ∧
      (∃ s ∈ check_a4c2352d23d0_27.items, matched check_a4c2352d23d0_27 e s = true) ∧
      (requiresAll check_a4c2352d23d0_27.mode = true → ∀ s ∈ check_a4c2352d23d0_27.items, accounted check_a4c2352d23d0_27 e s = true) :=
  confirmed_iff check_a4c2352d23d0_27 e
set_option maxRecDepth 4096 in
example : tests check_a4c2352d23d0_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
