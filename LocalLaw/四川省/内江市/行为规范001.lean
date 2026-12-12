import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_0ce8f41ab7e1_7 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_0ce8f41ab7e1_7 : Cases norm_0ce8f41ab7e1_7 .aligned .opposed := obligation _ _

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
-/
/- 原文节选　第六条　市商务部门应当会同市场监督管理、农业农村、城市管理行政执法等部门制定农贸市场建设规范，并向社会公布。 -/
def norm_28c996611771_6 : Norm := ⟨"市商务部门", "会同市场监督管理、农业农村、城市管理行政执法等部门制定农贸市场建设规范，并向社会公布", .require⟩
theorem cases_28c996611771_6 : Cases norm_28c996611771_6 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市场监督管理部门应当与农业农村等相关部门建立食用农产品市场销售质量安全监督管理衔接机制，加强信息共享，推动产地准出与市场准入管理有效衔接，保证农贸市场销售的食用农产品可追溯。 -/
def norm_28c996611771_19 : Norm := ⟨"市场监督管理部门", "与农业农村等相关部门建立食用农产品市场销售质量安全监督管理衔接机制，加强信息共享，推动产地准出与市场准入管理有效衔接，保证农贸市场销售的食用农产品可追溯", .require⟩
theorem cases_28c996611771_19 : Cases norm_28c996611771_19 .aligned .opposed := obligation _ _

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
-/
/- 原文节选　第十七条　市城市园林绿化行政主管部门应当建立城市园林绿化管理信息系统，对各类绿地开展普查，实施监测和监控，公布绿地建设、养护和管理的信息。 -/
def norm_01d02694f337_17 : Norm := ⟨"市城市园林绿化行政主管部门", "建立城市园林绿化管理信息系统，对各类绿地开展普查，实施监测和监控，公布绿地建设、养护和管理的信息", .require⟩
theorem cases_01d02694f337_17 : Cases norm_01d02694f337_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市城市园林绿化行政主管部门应当建立城市园林绿化信用信息管理工作制度，将城市园林绿化建设工程的建设、设计、施工和监理等单位以及城市绿地养护管理责任单位的信用状况纳入管理。 -/
def norm_01d02694f337_18 : Norm := ⟨"市城市园林绿化行政主管部门", "建立城市园林绿化信用信息管理工作制度，将城市园林绿化建设工程的建设、设计、施工和监理等单位以及城市绿地养护管理责任单位的信用状况纳入管理", .require⟩
theorem cases_01d02694f337_18 : Cases norm_01d02694f337_18 .aligned .opposed := obligation _ _

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
-/
/- 原文节选　第八条　市人民政府市容和环境卫生行政主管部门应当会同有关部门，组织编制本市市容标准，报市人民政府批准后公布实施。 -/
def norm_3a2a65458642_8 : Norm := ⟨"市人民政府市容和环境卫生行政主管部门", "会同有关部门，组织编制本市市容标准，报市人民政府批准后公布实施", .require⟩
theorem cases_3a2a65458642_8 : Cases norm_3a2a65458642_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　互联网租赁自行车企业应当确保车辆规范停放在划定区域，确保车辆整洁、完好，对堆积的车辆及时清运，对故障车辆及时回收。 -/
def norm_3a2a65458642_15 : Norm := ⟨"互联网租赁自行车企业", "确保车辆规范停放在划定区域，确保车辆整洁、完好，对堆积的车辆及时清运，对故障车辆及时回收", .require⟩
theorem cases_3a2a65458642_15 : Cases norm_3a2a65458642_15 .aligned .opposed := obligation _ _

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
-/
/- 原文节选　第十一条　公民应当遵守法律法规、公序良俗及其他文明行为规范，自觉抵制不文明行为。 -/
def norm_7f85c67e7fd1_11 : Norm := ⟨"公民", "遵守法律法规、公序良俗及其他文明行为规范，自觉抵制不文明行为", .require⟩
theorem cases_7f85c67e7fd1_11 : Cases norm_7f85c67e7fd1_11 .aligned .opposed := obligation _ _

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
-/
/- 原文节选　第十八条　建设单位应当在竣工验收合格后，向城建档案管理机构移交符合规定的海绵城市建设工程档案资料。 -/
def norm_d9e259300634_18 : Norm := ⟨"建设单位", "在竣工验收合格后，向城建档案管理机构移交符合规定的海绵城市建设工程档案资料", .require⟩
theorem cases_d9e259300634_18 : Cases norm_d9e259300634_18 .aligned .opposed := obligation _ _

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
-/
/- 原文节选　第十条　市城市管理行政主管部门应当会同相关部门制定生活垃圾管理工作应急预案。 -/
def norm_d0bb90d4f38e_10 : Norm := ⟨"市城市管理行政主管部门", "会同相关部门制定生活垃圾管理工作应急预案", .require⟩
theorem cases_d0bb90d4f38e_10 : Cases norm_d0bb90d4f38e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市城市管理行政主管部门应当就生活垃圾分类收集容器的颜色、图文标识、设置标准和地点等制定规范，并向社会公布。 -/
def norm_d0bb90d4f38e_13 : Norm := ⟨"市城市管理行政主管部门", "就生活垃圾分类收集容器的颜色、图文标识、设置标准和地点等制定规范，并向社会公布", .require⟩
theorem cases_d0bb90d4f38e_13 : Cases norm_d0bb90d4f38e_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾处理设施、场所。 -/
def norm_d0bb90d4f38e_14 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾处理设施、场所", .forbid⟩
theorem cases_d0bb90d4f38e_14 : Cases norm_d0bb90d4f38e_14 .opposed .aligned := prohibition _ _

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
-/
/- 原文节选　第七条　任何组织和个人不得进行违法建设。 -/
def norm_ba3efecb2ba9_7 : Norm := ⟨"任何组织和个人", "进行违法建设", .forbid⟩
theorem cases_ba3efecb2ba9_7 : Cases norm_ba3efecb2ba9_7 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　物业服务企业应当加强巡查，发现违法建设的予以劝阻并做好记录。 -/
def norm_ba3efecb2ba9_11 : Norm := ⟨"物业服务企业", "加强巡查，发现违法建设的予以劝阻并做好记录", .require⟩
theorem cases_ba3efecb2ba9_11 : Cases norm_ba3efecb2ba9_11 .aligned .opposed := obligation _ _

end LocalLaw.Duty
