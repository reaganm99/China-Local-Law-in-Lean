import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
-/
/- 原文节选　第六条　社会团体应当协助和配合有关部门开展不可降解塑料制品管理工作。 -/
def norm_91f41f89ee51_6 : Norm := ⟨"社会团体", "协助和配合有关部门开展不可降解塑料制品管理工作", .require⟩
theorem cases_91f41f89ee51_6 : Cases norm_91f41f89ee51_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县人民政府环境卫生主管部门应当完善城乡生活垃圾分类投放、分类收集、分类运输、分类处理的管理工作体系，建立不可降解塑料制品废弃物回收、利用和处置管理机制，明确回收单位责任，细化回收措施，推进塑料制品废弃物及时回收、资源化利用和无害化处理。 -/
def norm_91f41f89ee51_21 : Norm := ⟨"县人民政府环境卫生主管部门", "完善城乡生活垃圾分类投放、分类收集、分类运输、分类处理的管理工作体系，建立不可降解塑料制品废弃物回收、利用和处置管理机制，明确回收单位责任，细化回收措施，推进塑料制品废弃物及时回收、资源化利用和无害化处理", .require⟩
theorem cases_91f41f89ee51_21 : Cases norm_91f41f89ee51_21 .aligned .opposed := obligation _ _

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
-/
/- 原文节选　第五十二条　州人民代表大会及其常务委员会应当完善立法工作机制，采取立法工作专班等形式，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高立法质量和效率。 -/
def norm_ce90999cf0a1_52 : Norm := ⟨"州人民代表大会及其常务委员会", "完善立法工作机制，采取立法工作专班等形式，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高立法质量和效率", .require⟩
theorem cases_ce90999cf0a1_52 : Cases norm_ce90999cf0a1_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　州人民代表大会及其常务委员会应当加强专门委员会和常务委员会法制工作委员会的立法能力建设，加强立法工作队伍建设，推进立法人才队伍的专业化。 -/
def norm_ce90999cf0a1_60 : Norm := ⟨"州人民代表大会及其常务委员会", "加强专门委员会和常务委员会法制工作委员会的立法能力建设，加强立法工作队伍建设，推进立法人才队伍的专业化", .require⟩
theorem cases_ce90999cf0a1_60 : Cases norm_ce90999cf0a1_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_ce90999cf0a1_63 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_ce90999cf0a1_63 : Cases norm_ce90999cf0a1_63 .aligned .opposed := obligation _ _

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
-/
/- 原文节选　第六条　乡（镇）人民政府应当配合有关部门做好辖区内供热用热管理工作。 -/
def norm_9c863a61df97_6 : Norm := ⟨"乡（镇）人民政府", "配合有关部门做好辖区内供热用热管理工作", .require⟩
theorem cases_9c863a61df97_6 : Cases norm_9c863a61df97_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　供热单位应当在供热前完成供热系统检修、充水试压、排气及试运行等前期准备工作，并在充水试压前七十二小时通知热用户充水试压的具体时间、注意事项及应急联络方式，提醒热用户配合检查自有供热设施。 -/
def norm_9c863a61df97_15 : Norm := ⟨"供热单位", "在供热前完成供热系统检修、充水试压、排气及试运行等前期准备工作，并在充水试压前七十二小时通知热用户充水试压的具体时间、注意事项及应急联络方式，提醒热用户配合检查自有供热设施", .require⟩
theorem cases_9c863a61df97_15 : Cases norm_9c863a61df97_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供热单位应当制定供热事故抢险抢修应急预案并定期组织应急演练，建立与供热安全管理相适应的应急抢修队伍，配备应急抢修设备、物资等，在供热期内实行二十四小时应急备勤。 -/
def norm_9c863a61df97_22 : Norm := ⟨"供热单位", "制定供热事故抢险抢修应急预案并定期组织应急演练，建立与供热安全管理相适应的应急抢修队伍，配备应急抢修设备、物资等，在供热期内实行二十四小时应急备勤", .require⟩
theorem cases_9c863a61df97_22 : Cases norm_9c863a61df97_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供热单位应当配备相应的专业维修人员以及维修设施、设备，按照供热设施、设备维修管理的技术规程和质量标准，定期进行维修、养护，保证供热设施正常运转。 -/
def norm_9c863a61df97_30 : Norm := ⟨"供热单位", "配备相应的专业维修人员以及维修设施、设备，按照供热设施、设备维修管理的技术规程和质量标准，定期进行维修、养护，保证供热设施正常运转", .require⟩
theorem cases_9c863a61df97_30 : Cases norm_9c863a61df97_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各县行业主管部门应当根据本条例制定具体实施细则。 -/
def norm_9c863a61df97_37 : Norm := ⟨"各县行业主管部门", "根据本条例制定具体实施细则", .require⟩
theorem cases_9c863a61df97_37 : Cases norm_9c863a61df97_37 .aligned .opposed := obligation _ _

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
-/
/- 原文节选　第十条　自治州邮政管理部门应当统筹协调指导本行政区域内寄递安全管理工作，会同公安、交通运输、应急管理、市场监督管理等部门，建立健全沟通协调和信息共享机制，加强寄递渠道安全的监督管理。 -/
def norm_8bb3989fbee3_10 : Norm := ⟨"自治州邮政管理部门", "统筹协调指导本行政区域内寄递安全管理工作，会同公安、交通运输、应急管理、市场监督管理等部门，建立健全沟通协调和信息共享机制，加强寄递渠道安全的监督管理", .require⟩
theorem cases_8bb3989fbee3_10 : Cases norm_8bb3989fbee3_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　自治州邮政管理部门应当结合本行政区域的实际情况，依法制定寄递突发事件应急预案。 -/
def norm_8bb3989fbee3_20 : Norm := ⟨"自治州邮政管理部门", "结合本行政区域的实际情况，依法制定寄递突发事件应急预案", .require⟩
theorem cases_8bb3989fbee3_20 : Cases norm_8bb3989fbee3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　自治州邮政管理部门应当建立寄递服务社会监督机制，聘请社会监督员对寄递服务进行监督。 -/
def norm_8bb3989fbee3_21 : Norm := ⟨"自治州邮政管理部门", "建立寄递服务社会监督机制，聘请社会监督员对寄递服务进行监督", .require⟩
theorem cases_8bb3989fbee3_21 : Cases norm_8bb3989fbee3_21 .aligned .opposed := obligation _ _

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
-/
/- 原文节选　第八条　库区管理单位应当在库区周边设立管理保护标志和安全警示标牌，在隐患区域配置相应的水上安全救援设备，并采取相应的防护措施。 -/
def norm_cc3f7da3c0f6_8 : Norm := ⟨"库区管理单位", "在库区周边设立管理保护标志和安全警示标牌，在隐患区域配置相应的水上安全救援设备，并采取相应的防护措施", .require⟩
theorem cases_cc3f7da3c0f6_8 : Cases norm_cc3f7da3c0f6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县人民政府及其有关部门应当组织、指导库区周边乡（镇）人民政府、村民委员会，对中小学生、村民等开展防溺水宣传教育。 -/
def norm_cc3f7da3c0f6_10 : Norm := ⟨"县人民政府及其有关部门", "组织、指导库区周边乡（镇）人民政府、村民委员会，对中小学生、村民等开展防溺水宣传教育", .require⟩
theorem cases_cc3f7da3c0f6_10 : Cases norm_cc3f7da3c0f6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　水库管理单位应当制定水库调度运用计划、安全管理应急预案和特殊时期水位管控措施，并严格执行。 -/
def norm_cc3f7da3c0f6_12 : Norm := ⟨"水库管理单位", "制定水库调度运用计划、安全管理应急预案和特殊时期水位管控措施，并严格执行", .require⟩
theorem cases_cc3f7da3c0f6_12 : Cases norm_cc3f7da3c0f6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　自治州各级人民政府应当在库区保护范围内加强水土保持，增强水源涵养功能，防止水土流失，减少库区淤积。 -/
def norm_cc3f7da3c0f6_15 : Norm := ⟨"自治州各级人民政府", "在库区保护范围内加强水土保持，增强水源涵养功能，防止水土流失，减少库区淤积", .require⟩
theorem cases_cc3f7da3c0f6_15 : Cases norm_cc3f7da3c0f6_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
