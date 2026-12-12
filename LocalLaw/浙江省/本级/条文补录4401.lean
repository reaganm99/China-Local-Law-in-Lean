import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十七条（节选）　供养亲属抚恤金根据职工平均工资和生活费用变化等情况，由省社会保险行政部门会同财政部门适时提出调整方案，经省人民政府批准后执行。
会同分工核对
-/
def check_01e6c2befb13_37 : Rule := ⟨"供养亲属抚恤金根据职工平均工资和生活费用变化等情况，", "省社会保险行政部门", .assignment, .joint, "财政部门", "适时提出调整方案，经省人民政府批准后执行"⟩
theorem rule_01e6c2befb13_37 (e : Evidence) :
    review check_01e6c2befb13_37 e = outcome .assignment (e check_01e6c2befb13_37).performed ∧
      outcome .assignment (e check_01e6c2befb13_37).performed ≠ .pending ↔
    corresponds check_01e6c2befb13_37 e ∧ outcome .assignment (e check_01e6c2befb13_37).performed ≠ .pending :=
  review_iff check_01e6c2befb13_37 e
example : tests check_01e6c2befb13_37 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十四条（节选）　无线电管理机构应当会同市场监督管理部门，对生产、销售无线电发射设备进行监督检查。
会同办理义务核对
-/
def check_733d5bc98035_14 : Rule := ⟨"", "无线电管理机构", .duty, .joint, "市场监督管理部门", "对生产、销售无线电发射设备进行监督检查"⟩
theorem rule_733d5bc98035_14 (e : Evidence) :
    review check_733d5bc98035_14 e = outcome .duty (e check_733d5bc98035_14).performed ∧
      outcome .duty (e check_733d5bc98035_14).performed ≠ .pending ↔
    corresponds check_733d5bc98035_14 e ∧ outcome .duty (e check_733d5bc98035_14).performed ≠ .pending :=
  review_iff check_733d5bc98035_14 e
example : tests check_733d5bc98035_14 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第四十一条（节选）　村经济合作社管理人员及会计委托代理人员滥用职权、玩忽职守、徇私舞弊，损害村经济合作社及其成员合法权益的，由县级以上人民政府农业农村主管部门、乡镇人民政府会同财政等有关部门依法处理。
会同分工核对
-/
def check_edb23f184acc_41 : Rule := ⟨"村经济合作社管理人员及会计委托代理人员滥用职权、玩忽职守、徇私舞弊，损害村经济合作社及其成员合法权益的，", "县级以上人民政府农业农村主管部门、乡镇人民政府", .assignment, .joint, "财政等有关部门", "依法处理"⟩
theorem rule_edb23f184acc_41 (e : Evidence) :
    review check_edb23f184acc_41 e = outcome .assignment (e check_edb23f184acc_41).performed ∧
      outcome .assignment (e check_edb23f184acc_41).performed ≠ .pending ↔
    corresponds check_edb23f184acc_41 e ∧ outcome .assignment (e check_edb23f184acc_41).performed ≠ .pending :=
  review_iff check_edb23f184acc_41 e
example : tests check_edb23f184acc_41 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第六十六条（节选）　渔业资源损失赔偿费、补偿费的标准由省渔业行政主管部门会同省财政部门根据国家规定制定。
会同分工核对
-/
def check_1ff1733f35b3_66 : Rule := ⟨"渔业资源损失赔偿费、补偿费的标准", "省渔业行政主管部门", .assignment, .joint, "省财政部门", "根据国家规定制定"⟩
theorem rule_1ff1733f35b3_66 (e : Evidence) :
    review check_1ff1733f35b3_66 e = outcome .assignment (e check_1ff1733f35b3_66).performed ∧
      outcome .assignment (e check_1ff1733f35b3_66).performed ≠ .pending ↔
    corresponds check_1ff1733f35b3_66 e ∧ outcome .assignment (e check_1ff1733f35b3_66).performed ≠ .pending :=
  review_iff check_1ff1733f35b3_66 e
example : tests check_1ff1733f35b3_66 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第三十七条（节选）　交通运输、住房城乡建设主管部门应当会同有关部门，加强城乡公共交通服务体系和城市慢行系统建设，引导公众优先选择公共交通、自行车和步行等绿色低碳出行方式。
会同办理义务核对
-/
def check_6b589c75caf0_37 : Rule := ⟨"", "交通运输、住房城乡建设主管部门", .duty, .joint, "有关部门", "加强城乡公共交通服务体系和城市慢行系统建设，引导公众优先选择公共交通、自行车和步行等绿色低碳出行方式"⟩
theorem rule_6b589c75caf0_37 (e : Evidence) :
    review check_6b589c75caf0_37 e = outcome .duty (e check_6b589c75caf0_37).performed ∧
      outcome .duty (e check_6b589c75caf0_37).performed ≠ .pending ↔
    corresponds check_6b589c75caf0_37 e ∧ outcome .duty (e check_6b589c75caf0_37).performed ≠ .pending :=
  review_iff check_6b589c75caf0_37 e
example : tests check_6b589c75caf0_37 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第四十三条（节选）　市场监督管理部门应当会同有关部门，引导和监督产品碳标识认证、绿色产品认证等涉碳类认证评价活动，支持国际贸易、行业管理、市场采购、社会治理等领域采信认证结果，保障碳达峰碳中和认证制度体系规范有效实施。
会同办理义务核对
-/
def check_6b589c75caf0_43 : Rule := ⟨"", "市场监督管理部门", .duty, .joint, "有关部门", "引导和监督产品碳标识认证、绿色产品认证等涉碳类认证评价活动，支持国际贸易、行业管理、市场采购、社会治理等领域采信认证结果，保障碳达峰碳中和认证制度体系规范有效实施"⟩
theorem rule_6b589c75caf0_43 (e : Evidence) :
    review check_6b589c75caf0_43 e = outcome .duty (e check_6b589c75caf0_43).performed ∧
      outcome .duty (e check_6b589c75caf0_43).performed ≠ .pending ↔
    corresponds check_6b589c75caf0_43 e ∧ outcome .duty (e check_6b589c75caf0_43).performed ≠ .pending :=
  review_iff check_6b589c75caf0_43 e
example : tests check_6b589c75caf0_43 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第十一条（节选）　对港区内需同时占用土地、港口岸线和水域的港口设施项目，所在地港口主管部门应当会同同级自然资源、水域主管部门，根据设施的性质和功能，事先明确其所需占用的土地、港口岸线、水域的配置要求及其使用期限、期限届满后设施的处理等事项。
会同办理义务核对
-/
def check_8c2858cb0fb8_11 : Rule := ⟨"对港区内需同时占用土地、港口岸线和水域的港口设施项目，", "所在地港口主管部门", .duty, .joint, "同级自然资源、水域主管部门", "根据设施的性质和功能，事先明确其所需占用的土地、港口岸线、水域的配置要求及其使用期限、期限届满后设施的处理等事项"⟩
theorem rule_8c2858cb0fb8_11 (e : Evidence) :
    review check_8c2858cb0fb8_11 e = outcome .duty (e check_8c2858cb0fb8_11).performed ∧
      outcome .duty (e check_8c2858cb0fb8_11).performed ≠ .pending ↔
    corresponds check_8c2858cb0fb8_11 e ∧ outcome .duty (e check_8c2858cb0fb8_11).performed ≠ .pending :=
  review_iff check_8c2858cb0fb8_11 e
example : tests check_8c2858cb0fb8_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第三十三条（节选）　采矿权人在规定的期限内未达到治理要求的，治理备用金及其利息全部或者部分转为治理费用，由矿山所在地地质矿产主管部门会同有关部门组织治理，多余部分返还给采矿权人。
会同分工核对
-/
def check_92bb65534183_33 : Rule := ⟨"采矿权人在规定的期限内未达到治理要求的，治理备用金及其利息全部或者部分转为治理费用，", "矿山所在地地质矿产主管部门", .assignment, .joint, "有关部门", "组织治理，多余部分返还给采矿权人"⟩
theorem rule_92bb65534183_33 (e : Evidence) :
    review check_92bb65534183_33 e = outcome .assignment (e check_92bb65534183_33).performed ∧
      outcome .assignment (e check_92bb65534183_33).performed ≠ .pending ↔
    corresponds check_92bb65534183_33 e ∧ outcome .assignment (e check_92bb65534183_33).performed ≠ .pending :=
  review_iff check_92bb65534183_33 e
example : tests check_92bb65534183_33 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第三十七条（节选）　交通运输、住房城乡建设主管部门应当会同有关部门，加强城乡公共交通服务体系和城市慢行系统建设，引导公众优先选择公共交通、自行车和步行等绿色低碳出行方式。
会同办理义务核对
-/
def check_d7b78ac9e847_37 : Rule := ⟨"", "交通运输、住房城乡建设主管部门", .duty, .joint, "有关部门", "加强城乡公共交通服务体系和城市慢行系统建设，引导公众优先选择公共交通、自行车和步行等绿色低碳出行方式"⟩
theorem rule_d7b78ac9e847_37 (e : Evidence) :
    review check_d7b78ac9e847_37 e = outcome .duty (e check_d7b78ac9e847_37).performed ∧
      outcome .duty (e check_d7b78ac9e847_37).performed ≠ .pending ↔
    corresponds check_d7b78ac9e847_37 e ∧ outcome .duty (e check_d7b78ac9e847_37).performed ≠ .pending :=
  review_iff check_d7b78ac9e847_37 e
example : tests check_d7b78ac9e847_37 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第四十三条（节选）　市场监督管理部门应当会同有关部门，引导和监督产品碳标识认证、绿色产品认证等涉碳类认证评价活动，支持国际贸易、行业管理、市场采购、社会治理等领域采信认证结果，保障碳达峰碳中和认证制度体系规范有效实施。
会同办理义务核对
-/
def check_d7b78ac9e847_43 : Rule := ⟨"", "市场监督管理部门", .duty, .joint, "有关部门", "引导和监督产品碳标识认证、绿色产品认证等涉碳类认证评价活动，支持国际贸易、行业管理、市场采购、社会治理等领域采信认证结果，保障碳达峰碳中和认证制度体系规范有效实施"⟩
theorem rule_d7b78ac9e847_43 (e : Evidence) :
    review check_d7b78ac9e847_43 e = outcome .duty (e check_d7b78ac9e847_43).performed ∧
      outcome .duty (e check_d7b78ac9e847_43).performed ≠ .pending ↔
    corresponds check_d7b78ac9e847_43 e ∧ outcome .duty (e check_d7b78ac9e847_43).performed ≠ .pending :=
  review_iff check_d7b78ac9e847_43 e
example : tests check_d7b78ac9e847_43 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
