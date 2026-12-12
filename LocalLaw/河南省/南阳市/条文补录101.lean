import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文
第十一条　中小学校、幼儿园布局规划在报送审批前，市、县（市）教育、自然资源和规划、住房和城乡建设等主管部门应当采取座谈会、论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并将规划编制的依据、规划文本的主要内容和图纸等在政府网站予以公示，公示时间不得少于三十日。
市、县（市）教育、自然资源和规划、住房和城乡建设等主管部门应当充分考虑相关单位、专家学者和公众的意见，并在报送审批的材料中附具意见采纳情况和理由。
数量下限 · 「不得少于三十日」
-/
def check_190ef75e96d2_11 := floorMet 30
theorem rule_190ef75e96d2_11 (actual : Nat) : check_190ef75e96d2_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_190ef75e96d2_11 29, check_190ef75e96d2_11 30, check_190ef75e96d2_11 31) = (false, true, true) := by decide

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文
第八条　工业用地控制线由市人民政府组织划定，具体工作由市自然资源和规划主管部门负责，并遵循下列程序：
（一）会同市工业和信息化、发展改革、商务等部门根据市国土空间总体规划要求和市工业经济发展规划计划，提出划定建议；
（二）组织有关单位编制划定中心城区工业用地控制线方案；
（三）组织相关领域专家对中心城区工业用地控制线方案进行科学论证，形成中心城区工业用地控制线划定草案；
（四）将中心城区工业用地控制线划定草案向社会公示征求意见，公示期不得少于三十日；
（五）对专家和公众意见进行研究并及时予以反馈。
工业用地控制线划定方案经市人民政府批准后公布实施，并向市人民代表大会常务委员会备案。
市人民政府应当根据国民经济社会发展情况和国土空间总体规划要求，结合中心城区工业发展实际，每五年对工业用地控制线进行评估；确有必要的，按照划定程序进行修订。
数量下限 · 「不得少于三十日」
-/
def check_e2f170ec8502_8 := floorMet 30
theorem rule_e2f170ec8502_8 (actual : Nat) : check_e2f170ec8502_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e2f170ec8502_8 29, check_e2f170ec8502_8 30, check_e2f170ec8502_8 31) = (false, true, true) := by decide

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文
第三十四条　市、县(市）、区人民政府及其有关部门制定或者修改与市场主体生产经营活动密切相关的政策措施，应当为市场主体留出一般不少于三十日的适应调整期；涉及行业限制性措施调整的，在听取相关行业企业意见的基础上合理设置缓冲过渡期。
数量下限 · 「不少于三十日」
-/
def check_17ce3eecf48b_34 := floorMet 30
theorem rule_17ce3eecf48b_34 (actual : Nat) : check_17ce3eecf48b_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_17ce3eecf48b_34 29, check_17ce3eecf48b_34 30, check_17ce3eecf48b_34 31) = (false, true, true) := by decide

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文
第二十三条　道路停车泊位根据不同路段、不同时间的停车需求状况，实行免费停放和收费停放两种方式。
收费道路停车泊位的管理应当遵守下列规定：
（一）收费标准由发展改革部门遵循惠民利民原则，依法制定；
（二）免费停车时间不得少于一小时，并予以公示；
（三）在夜间实行免费停放，具体免费时段由公安机关按照道路通行情况及周边停车需求确定，并予以公示；
（四）在显著位置公示收费主体、收费依据、收费标准、收费时段、投诉方式、联系电话等信息。
数量下限 · 「不得少于一小时」
-/
def check_076b07001083_23 := floorMet 1
theorem rule_076b07001083_23 (actual : Nat) : check_076b07001083_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_076b07001083_23 0, check_076b07001083_23 1, check_076b07001083_23 2) = (false, true, true) := by decide

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文
第十七条　城市管理综合执法部门在进行调查、检查、核查以及实施行政强制措施等执法活动时，行政执法人员不得少于两人，并应当主动向当事人或者相关人员出示行政执法证；未出示行政执法证的，当事人或者相关人员有权拒绝。
数量下限 · 「不得少于两人」
-/
def check_510eb21a9bfa_17 := floorMet 2
theorem rule_510eb21a9bfa_17 (actual : Nat) : check_510eb21a9bfa_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_510eb21a9bfa_17 1, check_510eb21a9bfa_17 2, check_510eb21a9bfa_17 3) = (false, true, true) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第十条　建设工程项目应当规划配套附属绿化用地，其绿地率应当达到下列标准：
（一）新建居住区（含居住区、居住小区、居住组团）绿地率不低于百分之三十五，其中中心绿地的设置按照国家有关规范执行；
（二）新建单位附属绿地率不低于百分之三十五，其中机关团体、公共文化设施、高等院校、宾馆、医疗、养老机构不低于百分之四十；
（三）园林景观路绿地率不低于百分之四十，红线宽度大于五十米的道路绿地率不低于百分之三十，红线宽度在四十至五十米的道路绿地率不低于百分之二十五，红线宽度小于四十米的道路绿地率不低于百分之二十；
（四）其他建设项目的绿地率标准按照国家有关规定执行。
本条第一款第一项、第二项、第三项规定属于旧城区改造的，其绿地率可以降低五个百分点。
建设工程项目兼具商住等多种功能的，以其建筑面积占总建筑面积比例最大部分的使用性质确定绿地率标准。
比例下限 · 「不低于百分之二十五」
-/
def check_2aa627e0ad32_10 := fractionMin 25 100
theorem rule_2aa627e0ad32_10 (total part : Nat) :
    check_2aa627e0ad32_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_2aa627e0ad32_10 100 24, check_2aa627e0ad32_10 100 25, check_2aa627e0ad32_10 100 26, check_2aa627e0ad32_10 0 0, check_2aa627e0ad32_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文
第二十四条　禁止擅自占用城市绿地。
因建设或者其他特殊需要临时占用城市绿地的，由市、县（市）城市绿化行政主管部门审批，临时占用时间不得超过一年。临时占用单位或者个人应当在占用期限届满前恢复绿地原状，造成损失的，应当承担赔偿责任。
占用单位或者个人应当在其所占用绿地明显位置设置公示牌，标明占用单位、批准单位、占用面积、占用期限及监督电话等信息。
数量上限 · 「不得超过一年」
-/
def check_2aa627e0ad32_24 := ceilingMet 1
theorem rule_2aa627e0ad32_24 (actual : Nat) : check_2aa627e0ad32_24 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_2aa627e0ad32_24 0, check_2aa627e0ad32_24 1, check_2aa627e0ad32_24 2) = (true, true, false) := by decide

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文
第十八条　工业涂装企业和涉及喷涂作业的机动车维修服务企业，应当按照规定安装、使用污染防治设施，采用低毒、低挥发性原辅材料，或者进行工艺改造，对原辅材料储运、加工生产、废弃物处置等环节实施全过程控制，并建立台账，台账保存期限不得少于五年。
数量下限 · 「不得少于五年」
-/
def check_3c1549533e0f_18 := floorMet 5
theorem rule_3c1549533e0f_18 (actual : Nat) : check_3c1549533e0f_18 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_3c1549533e0f_18 4, check_3c1549533e0f_18 5, check_3c1549533e0f_18 6) = (false, true, true) := by decide

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文
第二十二条　电梯维护保养单位对其维护保养的电梯安全性能负责，开展电梯日常维护保养工作应当遵守下列规定：
（一）在业务所在地有固定的经营场所，配备与其工作量相适应的作业人员、施工设备、检测仪器；
（二）进行现场作业时，持证作业人员不得少于二人；作业现场应当设立警示标志，采取安全防护措施，保证作业安全；
（三）与电梯使用单位签订电梯日常维护保养合同；维护保养合同应当包含安全技术规范规定的维护保养内容和要求、时间频次和期限，以及双方的权利、义务等内容；
（四）如实记载维护保养和故障处置情况，建立维护保养和故障处置记录；记录可以采取电子化方式，并至少保存四年；
（五）不得将电梯日常维护保养业务转包、分包，或者变相转包、分包；
（六）不得出租、出借电梯维护保养资质；
（七）不得在电梯控制系统中设置或者变相设置技术障碍；
（八）法律、法规和安全技术规范规定的其他安全管理职责。
数量下限 · 「不得少于二人」
-/
def check_21708708c562_22 := floorMet 2
theorem rule_21708708c562_22 (actual : Nat) : check_21708708c562_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_21708708c562_22 1, check_21708708c562_22 2, check_21708708c562_22 3) = (false, true, true) := by decide

end LocalLaw.Supplement
