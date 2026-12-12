import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
-/
/- 原文节选　第三十五条　常务委员会组成人员应当认真准备审议意见。 -/
def norm_a5cd4a92aa86_35 : Norm := ⟨"常务委员会组成人员", "认真准备审议意见", .require⟩
theorem cases_a5cd4a92aa86_35 : Cases norm_a5cd4a92aa86_35 .aligned .opposed := obligation _ _

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
-/
/- 原文节选　第七十五条　市人民代表大会常务委员会法制工作委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_ad4a4313dbf9_75 : Norm := ⟨"市人民代表大会常务委员会法制工作委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_ad4a4313dbf9_75 : Cases norm_ad4a4313dbf9_75 .aligned .opposed := obligation _ _

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
-/
/- 原文节选　第二十二条　任何单位和个人不得擅自挖掘城市道路。 -/
def norm_758078a36296_22 : Norm := ⟨"任何单位和个人", "擅自挖掘城市道路", .forbid⟩
theorem cases_758078a36296_22 : Cases norm_758078a36296_22 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　环境卫生作业单位应当按照城市容貌标准和环境卫生标准，规范作业，本着方便、周到的原则，不断拓展服务领域，提高服务水平。 -/
def norm_758078a36296_33 : Norm := ⟨"环境卫生作业单位", "按照城市容貌标准和环境卫生标准，规范作业，本着方便、周到的原则，不断拓展服务领域，提高服务水平", .require⟩
theorem cases_758078a36296_33 : Cases norm_758078a36296_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人应当将装饰装修房屋过程中产生的建筑垃圾与生活垃圾分别收集，并堆放到指定地点。 -/
def norm_758078a36296_35 : Norm := ⟨"任何单位和个人", "将装饰装修房屋过程中产生的建筑垃圾与生活垃圾分别收集，并堆放到指定地点", .require⟩
theorem cases_758078a36296_35 : Cases norm_758078a36296_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市容和环境卫生主管部门及环境卫生作业单位应当定期对环境卫生作业人员进行培训。 -/
def norm_758078a36296_43 : Norm := ⟨"市容和环境卫生主管部门及环境卫生作业单位", "定期对环境卫生作业人员进行培训", .require⟩
theorem cases_758078a36296_43 : Cases norm_758078a36296_43 .aligned .opposed := obligation _ _

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
-/
/- 原文节选　第七条　那曲冬虫夏草行业协会应当强化规则意识，加强自律管理，引导会员守法经营，开展品质评价、商标保护、品牌推介、权益维护、交流培训等活动，推动那曲冬虫夏草产业高质量发展。 -/
def norm_5972f075a288_7 : Norm := ⟨"那曲冬虫夏草行业协会", "强化规则意识，加强自律管理，引导会员守法经营，开展品质评价、商标保护、品牌推介、权益维护、交流培训等活动，推动那曲冬虫夏草产业高质量发展", .require⟩
theorem cases_5972f075a288_7 : Cases norm_5972f075a288_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府林业草原主管部门应当会同有关部门根据那曲冬虫夏草资源普查结果，组织编制全市那曲冬虫夏草保护发展规划，明确相关保护措施。 -/
def norm_5972f075a288_11 : Norm := ⟨"市人民政府林业草原主管部门", "会同有关部门根据那曲冬虫夏草资源普查结果，组织编制全市那曲冬虫夏草保护发展规划，明确相关保护措施", .require⟩
theorem cases_5972f075a288_11 : Cases norm_5972f075a288_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（区）人民政府林业草原主管部门以及其他有关部门应当监视、监测环境对那曲冬虫夏草生长的影响，并采取措施，维护和改善那曲冬虫夏草的生长条件。 -/
def norm_5972f075a288_12 : Norm := ⟨"县（区）人民政府林业草原主管部门以及其他有关部门", "监视、监测环境对那曲冬虫夏草生长的影响，并采取措施，维护和改善那曲冬虫夏草的生长条件", .require⟩
theorem cases_5972f075a288_12 : Cases norm_5972f075a288_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县（区）林业草原主管部门应当结合行政区域实际情况，根据那曲市那曲冬虫夏草保护发展规划，制定那曲冬虫夏草保护发展规划实施方案，科学合理确定采集方式、采集范围、采集期限以及相关管理措施。 -/
def norm_5972f075a288_16 : Norm := ⟨"县（区）林业草原主管部门", "结合行政区域实际情况，根据那曲市那曲冬虫夏草保护发展规划，制定那曲冬虫夏草保护发展规划实施方案，科学合理确定采集方式、采集范围、采集期限以及相关管理措施", .require⟩
theorem cases_5972f075a288_16 : Cases norm_5972f075a288_16 .aligned .opposed := obligation _ _

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
-/
/- 原文节选　第十六条　任何单位和个人不得涂改、损毁或者擅自移动饮用水水源保护区和保护范围的地理界标、警示标志、隔离设施、监控设施等。 -/
def norm_fad54f77c27e_16 : Norm := ⟨"任何单位和个人", "涂改、损毁或者擅自移动饮用水水源保护区和保护范围的地理界标、警示标志、隔离设施、监控设施等", .forbid⟩
theorem cases_fad54f77c27e_16 : Cases norm_fad54f77c27e_16 .opposed .aligned := prohibition _ _

end LocalLaw.Duty
