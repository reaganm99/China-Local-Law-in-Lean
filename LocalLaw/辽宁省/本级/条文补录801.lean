import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第六条（节选）　省水行政主管部门负责工程保护和供用水统筹配置的监督管理工作。
直接负责事项
-/
def check_16a55e2d1ea0_6 : Rule := ⟨.direct, "省水行政主管部门", "工程保护和供用水统筹配置的监督管理工作"⟩
theorem rule_16a55e2d1ea0_6 (x : Record) :
    assess check_16a55e2d1ea0_6 x = .missing ↔
      x.inScope check_16a55e2d1ea0_6.office check_16a55e2d1ea0_6.matter = .yes ∧
      allocation check_16a55e2d1ea0_6 x = .yes ∧ x.performed check_16a55e2d1ea0_6.office check_16a55e2d1ea0_6.matter = .no :=
  missing_iff _ _
example : tests check_16a55e2d1ea0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第三条（节选）　设区的市（以下简称市）人民政府负责本行政区域内义务教育的实施管理工作。
直接负责事项
-/
def check_97cce4475a5f_3 : Rule := ⟨.direct, "设区的市（以下简称市）人民政府", "本行政区域内义务教育的实施管理工作"⟩
theorem rule_97cce4475a5f_3 (x : Record) :
    assess check_97cce4475a5f_3 x = .missing ↔
      x.inScope check_97cce4475a5f_3.office check_97cce4475a5f_3.matter = .yes ∧
      allocation check_97cce4475a5f_3 x = .yes ∧ x.performed check_97cce4475a5f_3.office check_97cce4475a5f_3.matter = .no :=
  missing_iff _ _
example : tests check_97cce4475a5f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第六条（节选）　其他有关部门在各自职责范围内，负责乡村振兴促进相关工作。
职责分工事项
-/
def check_eb0bbe4c8b6d_6 : Rule := ⟨.allocated, "其他有关部门", "负责乡村振兴促进相关工作"⟩
theorem rule_eb0bbe4c8b6d_6 (x : Record) :
    assess check_eb0bbe4c8b6d_6 x = .missing ↔
      x.inScope check_eb0bbe4c8b6d_6.office check_eb0bbe4c8b6d_6.matter = .yes ∧
      allocation check_eb0bbe4c8b6d_6 x = .yes ∧ x.performed check_eb0bbe4c8b6d_6.office check_eb0bbe4c8b6d_6.matter = .no :=
  missing_iff _ _
example : tests check_eb0bbe4c8b6d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第五条（节选）　省、市、县人民政府人力资源社会保障行政部门负责本行政区域内人力资源市场的管理工作。
直接负责事项
-/
def check_7dddee3249dd_5 : Rule := ⟨.direct, "省、市、县人民政府人力资源社会保障行政部门", "本行政区域内人力资源市场的管理工作"⟩
theorem rule_7dddee3249dd_5 (x : Record) :
    assess check_7dddee3249dd_5 x = .missing ↔
      x.inScope check_7dddee3249dd_5.office check_7dddee3249dd_5.matter = .yes ∧
      allocation check_7dddee3249dd_5 x = .yes ∧ x.performed check_7dddee3249dd_5.office check_7dddee3249dd_5.matter = .no :=
  missing_iff _ _
example : tests check_7dddee3249dd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十七条（节选）　省人民代表大会常务委员会负责对实施决定的国家机关进行监督。
直接负责事项
-/
def check_a0b54798f6c9_17 : Rule := ⟨.direct, "省人民代表大会常务委员会", "对实施决定的国家机关进行监督"⟩
theorem rule_a0b54798f6c9_17 (x : Record) :
    assess check_a0b54798f6c9_17 x = .missing ↔
      x.inScope check_a0b54798f6c9_17.office check_a0b54798f6c9_17.matter = .yes ∧
      allocation check_a0b54798f6c9_17 x = .yes ∧ x.performed check_a0b54798f6c9_17.office check_a0b54798f6c9_17.matter = .no :=
  missing_iff _ _
example : tests check_a0b54798f6c9_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第七条（节选）　省、市、县价格主管部门负责本行政区域内的价格监督检查工作。
直接负责事项
-/
def check_74eb9f6ab263_7 : Rule := ⟨.direct, "省、市、县价格主管部门", "本行政区域内的价格监督检查工作"⟩
theorem rule_74eb9f6ab263_7 (x : Record) :
    assess check_74eb9f6ab263_7 x = .missing ↔
      x.inScope check_74eb9f6ab263_7.office check_74eb9f6ab263_7.matter = .yes ∧
      allocation check_74eb9f6ab263_7 x = .yes ∧ x.performed check_74eb9f6ab263_7.office check_74eb9f6ab263_7.matter = .no :=
  missing_iff _ _
example : tests check_74eb9f6ab263_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第五条（节选）　省、市、县人民政府工业和信息化主管部门负责本行政区域内企业合法权益保护的协调和服务等具体工作。
直接负责事项
-/
def check_53e4e1419acc_5 : Rule := ⟨.direct, "省、市、县人民政府工业和信息化主管部门", "本行政区域内企业合法权益保护的协调和服务等具体工作"⟩
theorem rule_53e4e1419acc_5 (x : Record) :
    assess check_53e4e1419acc_5 x = .missing ↔
      x.inScope check_53e4e1419acc_5.office check_53e4e1419acc_5.matter = .yes ∧
      allocation check_53e4e1419acc_5 x = .yes ∧ x.performed check_53e4e1419acc_5.office check_53e4e1419acc_5.matter = .no :=
  missing_iff _ _
example : tests check_53e4e1419acc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第四条（节选）　发展改革、教育、公安、城建、民政、财政、规划、卫生、工商等行政部门在各自的职责范围内做好全民健身相关的工作。
职责分工事项
-/
def check_8524f5f043c9_4 : Rule := ⟨.allocated, "发展改革、教育、公安、城建、民政、财政、规划、卫生、工商等行政部门", "做好全民健身相关的工作"⟩
theorem rule_8524f5f043c9_4 (x : Record) :
    assess check_8524f5f043c9_4 x = .missing ↔
      x.inScope check_8524f5f043c9_4.office check_8524f5f043c9_4.matter = .yes ∧
      allocation check_8524f5f043c9_4 x = .yes ∧ x.performed check_8524f5f043c9_4.office check_8524f5f043c9_4.matter = .no :=
  missing_iff _ _
example : tests check_8524f5f043c9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第六条（节选）　发展和改革、财政、住房和城乡建设、工商行政管理、质量技术监督、安全生产监督等部门在各自职责范围内，做好公共安全技术防范的有关工作。
职责分工事项
-/
def check_e126017d3aba_6 : Rule := ⟨.allocated, "发展和改革、财政、住房和城乡建设、工商行政管理、质量技术监督、安全生产监督等部门", "做好公共安全技术防范的有关工作"⟩
theorem rule_e126017d3aba_6 (x : Record) :
    assess check_e126017d3aba_6 x = .missing ↔
      x.inScope check_e126017d3aba_6.office check_e126017d3aba_6.matter = .yes ∧
      allocation check_e126017d3aba_6 x = .yes ∧ x.performed check_e126017d3aba_6.office check_e126017d3aba_6.matter = .no :=
  missing_iff _ _
example : tests check_e126017d3aba_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第十九条（节选）　乡（镇）人民政府和村民委员会负责乡道、村道的非专业化养护。
直接负责事项
-/
def check_fd7c93069473_19 : Rule := ⟨.direct, "乡（镇）人民政府和村民委员会", "乡道、村道的非专业化养护"⟩
theorem rule_fd7c93069473_19 (x : Record) :
    assess check_fd7c93069473_19 x = .missing ↔
      x.inScope check_fd7c93069473_19.office check_fd7c93069473_19.matter = .yes ∧
      allocation check_fd7c93069473_19 x = .yes ∧ x.performed check_fd7c93069473_19.office check_fd7c93069473_19.matter = .no :=
  missing_iff _ _
example : tests check_fd7c93069473_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三条（节选）　公安机关负责养犬管理工作。
直接负责事项
-/
def check_484b83c44705_3 : Rule := ⟨.direct, "公安机关", "养犬管理工作"⟩
theorem rule_484b83c44705_3 (x : Record) :
    assess check_484b83c44705_3 x = .missing ↔
      x.inScope check_484b83c44705_3.office check_484b83c44705_3.matter = .yes ∧
      allocation check_484b83c44705_3 x = .yes ∧ x.performed check_484b83c44705_3.office check_484b83c44705_3.matter = .no :=
  missing_iff _ _
example : tests check_484b83c44705_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五条（节选）　省、市、县人民政府民政部门负责本行政区域内养老服务的指导、管理和监督工作。
直接负责事项
-/
def check_a83ad8cdf931_5 : Rule := ⟨.direct, "省、市、县人民政府民政部门", "本行政区域内养老服务的指导、管理和监督工作"⟩
theorem rule_a83ad8cdf931_5 (x : Record) :
    assess check_a83ad8cdf931_5 x = .missing ↔
      x.inScope check_a83ad8cdf931_5.office check_a83ad8cdf931_5.matter = .yes ∧
      allocation check_a83ad8cdf931_5 x = .yes ∧ x.performed check_a83ad8cdf931_5.office check_a83ad8cdf931_5.matter = .no :=
  missing_iff _ _
example : tests check_a83ad8cdf931_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十三条（节选）　自然资源部门、住房城乡建设部门应当按照各自职责依法对养老服务设施规划实施情况、建设活动实施监督管理。
职责分工事项
-/
def check_a83ad8cdf931_13 : Rule := ⟨.allocated, "自然资源部门、住房城乡建设部门", "依法对养老服务设施规划实施情况、建设活动实施监督管理"⟩
theorem rule_a83ad8cdf931_13 (x : Record) :
    assess check_a83ad8cdf931_13 x = .missing ↔
      x.inScope check_a83ad8cdf931_13.office check_a83ad8cdf931_13.matter = .yes ∧
      allocation check_a83ad8cdf931_13 x = .yes ∧ x.performed check_a83ad8cdf931_13.office check_a83ad8cdf931_13.matter = .no :=
  missing_iff _ _
example : tests check_a83ad8cdf931_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第二条（节选）　其他有关部门按照各自职责分工，负责农业机械化促进相关工作。
职责分工事项
-/
def check_fe950581c609_2 : Rule := ⟨.allocated, "其他有关部门", "负责农业机械化促进相关工作"⟩
theorem rule_fe950581c609_2 (x : Record) :
    assess check_fe950581c609_2 x = .missing ↔
      x.inScope check_fe950581c609_2.office check_fe950581c609_2.matter = .yes ∧
      allocation check_fe950581c609_2 x = .yes ∧ x.performed check_fe950581c609_2.office check_fe950581c609_2.matter = .no :=
  missing_iff _ _
example : tests check_fe950581c609_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第七条（节选）　乡、镇人民政府负责本辖区的农业资源综合管理与保护工作。
直接负责事项
-/
def check_fab2807a45f4_7 : Rule := ⟨.direct, "乡、镇人民政府", "本辖区的农业资源综合管理与保护工作"⟩
theorem rule_fab2807a45f4_7 (x : Record) :
    assess check_fab2807a45f4_7 x = .missing ↔
      x.inScope check_fab2807a45f4_7.office check_fab2807a45f4_7.matter = .yes ∧
      allocation check_fab2807a45f4_7 x = .yes ∧ x.performed check_fab2807a45f4_7.office check_fab2807a45f4_7.matter = .no :=
  missing_iff _ _
example : tests check_fab2807a45f4_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十二条（节选）　农业资源区划行政主管部门负责编制综合农业区划和农业区域开发总体规划。
直接负责事项
-/
def check_fab2807a45f4_12 : Rule := ⟨.direct, "农业资源区划行政主管部门", "编制综合农业区划和农业区域开发总体规划"⟩
theorem rule_fab2807a45f4_12 (x : Record) :
    assess check_fab2807a45f4_12 x = .missing ↔
      x.inScope check_fab2807a45f4_12.office check_fab2807a45f4_12.matter = .yes ∧
      allocation check_fab2807a45f4_12 x = .yes ∧ x.performed check_fab2807a45f4_12.office check_fab2807a45f4_12.matter = .no :=
  missing_iff _ _
example : tests check_fab2807a45f4_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十三条（节选）　乡、县农业承包合同仲裁委员会负责农业承包合同纠纷的调解、仲裁。
直接负责事项
-/
def check_77494c24e603_33 : Rule := ⟨.direct, "乡、县农业承包合同仲裁委员会", "农业承包合同纠纷的调解、仲裁"⟩
theorem rule_77494c24e603_33 (x : Record) :
    assess check_77494c24e603_33 x = .missing ↔
      x.inScope check_77494c24e603_33.office check_77494c24e603_33.matter = .yes ∧
      allocation check_77494c24e603_33 x = .yes ∧ x.performed check_77494c24e603_33.office check_77494c24e603_33.matter = .no :=
  missing_iff _ _
example : tests check_77494c24e603_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三条（节选）　发展改革、财政、科技、公安、教育、市场监管、知识产权等部门按照各自职责，做好相关工作。
职责分工事项
-/
def check_84f422e01734_3 : Rule := ⟨.allocated, "发展改革、财政、科技、公安、教育、市场监管、知识产权等部门", "做好相关工作"⟩
theorem rule_84f422e01734_3 (x : Record) :
    assess check_84f422e01734_3 x = .missing ↔
      x.inScope check_84f422e01734_3.office check_84f422e01734_3.matter = .yes ∧
      allocation check_84f422e01734_3 x = .yes ∧ x.performed check_84f422e01734_3.office check_84f422e01734_3.matter = .no :=
  missing_iff _ _
example : tests check_84f422e01734_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十五条（节选）　农村集体经济组织管理机构负责本权属单位集体资产的管理工作。
直接负责事项
-/
def check_5695f3c00412_15 : Rule := ⟨.direct, "农村集体经济组织管理机构", "本权属单位集体资产的管理工作"⟩
theorem rule_5695f3c00412_15 (x : Record) :
    assess check_5695f3c00412_15 x = .missing ↔
      x.inScope check_5695f3c00412_15.office check_5695f3c00412_15.matter = .yes ∧
      allocation check_5695f3c00412_15 x = .yes ∧ x.performed check_5695f3c00412_15.office check_5695f3c00412_15.matter = .no :=
  missing_iff _ _
example : tests check_5695f3c00412_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第四条（节选）　省司法行政部门负责本省行政区域内鉴定机构和鉴定人的登记、名册编制和公告以及司法鉴定活动的监督管理工作。
直接负责事项
-/
def check_bd4bf52e716e_4 : Rule := ⟨.direct, "省司法行政部门", "本省行政区域内鉴定机构和鉴定人的登记、名册编制和公告以及司法鉴定活动的监督管理工作"⟩
theorem rule_bd4bf52e716e_4 (x : Record) :
    assess check_bd4bf52e716e_4 x = .missing ↔
      x.inScope check_bd4bf52e716e_4.office check_bd4bf52e716e_4.matter = .yes ∧
      allocation check_bd4bf52e716e_4 x = .yes ∧ x.performed check_bd4bf52e716e_4.office check_bd4bf52e716e_4.matter = .no :=
  missing_iff _ _
example : tests check_bd4bf52e716e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二十六条（节选）　环境卫生主管部门负责生活垃圾管理有关工作。
直接负责事项
-/
def check_4ccffeecb6d9_26 : Rule := ⟨.direct, "环境卫生主管部门", "生活垃圾管理有关工作"⟩
theorem rule_4ccffeecb6d9_26 (x : Record) :
    assess check_4ccffeecb6d9_26 x = .missing ↔
      x.inScope check_4ccffeecb6d9_26.office check_4ccffeecb6d9_26.matter = .yes ∧
      allocation check_4ccffeecb6d9_26 x = .yes ∧ x.performed check_4ccffeecb6d9_26.office check_4ccffeecb6d9_26.matter = .no :=
  missing_iff _ _
example : tests check_4ccffeecb6d9_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十九条（节选）　发展改革、工业和信息化、商务等主管部门应当按照各自职责推动退役风电、光伏设备等新兴固体废物综合利用技术研发及产业化应用；
职责分工事项
-/
def check_4ccffeecb6d9_49 : Rule := ⟨.allocated, "发展改革、工业和信息化、商务等主管部门", "推动退役风电、光伏设备等新兴固体废物综合利用技术研发及产业化应用"⟩
theorem rule_4ccffeecb6d9_49 (x : Record) :
    assess check_4ccffeecb6d9_49 x = .missing ↔
      x.inScope check_4ccffeecb6d9_49.office check_4ccffeecb6d9_49.matter = .yes ∧
      allocation check_4ccffeecb6d9_49 x = .yes ∧ x.performed check_4ccffeecb6d9_49.office check_4ccffeecb6d9_49.matter = .no :=
  missing_iff _ _
example : tests check_4ccffeecb6d9_49 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第三条（节选）　政府有关部门和铁路、邮电、电力等部门应当按照各自职责，配合民政部门做好地名管理工作。
职责分工事项
-/
def check_30a7c90e68c7_3 : Rule := ⟨.allocated, "政府有关部门和铁路、邮电、电力等部门", "配合民政部门做好地名管理工作"⟩
theorem rule_30a7c90e68c7_3 (x : Record) :
    assess check_30a7c90e68c7_3 x = .missing ↔
      x.inScope check_30a7c90e68c7_3.office check_30a7c90e68c7_3.matter = .yes ∧
      allocation check_30a7c90e68c7_3 x = .yes ∧ x.performed check_30a7c90e68c7_3.office check_30a7c90e68c7_3.matter = .no :=
  missing_iff _ _
example : tests check_30a7c90e68c7_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十九条（节选）　各级民政部门负责编纂本行政区域标准地名出版物；
直接负责事项
-/
def check_30a7c90e68c7_19 : Rule := ⟨.direct, "各级民政部门", "编纂本行政区域标准地名出版物"⟩
theorem rule_30a7c90e68c7_19 (x : Record) :
    assess check_30a7c90e68c7_19 x = .missing ↔
      x.inScope check_30a7c90e68c7_19.office check_30a7c90e68c7_19.matter = .yes ∧
      allocation check_30a7c90e68c7_19 x = .yes ∧ x.performed check_30a7c90e68c7_19.office check_30a7c90e68c7_19.matter = .no :=
  missing_iff _ _
example : tests check_30a7c90e68c7_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第三条（节选）　其他有关部门在各自职责范围内依法做好地质环境保护的有关工作。
职责分工事项
-/
def check_cf5fb2bd5728_3 : Rule := ⟨.allocated, "其他有关部门", "依法做好地质环境保护的有关工作"⟩
theorem rule_cf5fb2bd5728_3 (x : Record) :
    assess check_cf5fb2bd5728_3 x = .missing ↔
      x.inScope check_cf5fb2bd5728_3.office check_cf5fb2bd5728_3.matter = .yes ∧
      allocation check_cf5fb2bd5728_3 x = .yes ∧ x.performed check_cf5fb2bd5728_3.office check_cf5fb2bd5728_3.matter = .no :=
  missing_iff _ _
example : tests check_cf5fb2bd5728_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第四条（节选）　发展改革、财政、自然资源、生态环境、民政、文化和旅游、应急管理等部门应当按照各自职责，依法做好城市更新相关工作。
职责分工事项
-/
def check_5989b6e871b5_4 : Rule := ⟨.allocated, "发展改革、财政、自然资源、生态环境、民政、文化和旅游、应急管理等部门", "依法做好城市更新相关工作"⟩
theorem rule_5989b6e871b5_4 (x : Record) :
    assess check_5989b6e871b5_4 x = .missing ↔
      x.inScope check_5989b6e871b5_4.office check_5989b6e871b5_4.matter = .yes ∧
      allocation check_5989b6e871b5_4 x = .yes ∧ x.performed check_5989b6e871b5_4.office check_5989b6e871b5_4.matter = .no :=
  missing_iff _ _
example : tests check_5989b6e871b5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第四条（节选）　省住房和城乡建设行政主管部门负责全省城镇规划区内的城镇绿化工作。
直接负责事项
-/
def check_6dc80aa549da_4 : Rule := ⟨.direct, "省住房和城乡建设行政主管部门", "全省城镇规划区内的城镇绿化工作"⟩
theorem rule_6dc80aa549da_4 (x : Record) :
    assess check_6dc80aa549da_4 x = .missing ↔
      x.inScope check_6dc80aa549da_4.office check_6dc80aa549da_4.matter = .yes ∧
      allocation check_6dc80aa549da_4 x = .yes ∧ x.performed check_6dc80aa549da_4.office check_6dc80aa549da_4.matter = .no :=
  missing_iff _ _
example : tests check_6dc80aa549da_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文节选
第三条（节选）　其他有关部门按照各自职责，做好基层群众性自治组织工作清单管理相关工作。
职责分工事项
-/
def check_f2ac13c1d25c_3 : Rule := ⟨.allocated, "其他有关部门", "做好基层群众性自治组织工作清单管理相关工作"⟩
theorem rule_f2ac13c1d25c_3 (x : Record) :
    assess check_f2ac13c1d25c_3 x = .missing ↔
      x.inScope check_f2ac13c1d25c_3.office check_f2ac13c1d25c_3.matter = .yes ∧
      allocation check_f2ac13c1d25c_3 x = .yes ∧ x.performed check_f2ac13c1d25c_3.office check_f2ac13c1d25c_3.matter = .no :=
  missing_iff _ _
example : tests check_f2ac13c1d25c_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第四条（节选）　省环境保护行政主管部门负责大伙房水库输水工程的水污染防治工作。
直接负责事项
-/
def check_f03923fd2e64_4 : Rule := ⟨.direct, "省环境保护行政主管部门", "大伙房水库输水工程的水污染防治工作"⟩
theorem rule_f03923fd2e64_4 (x : Record) :
    assess check_f03923fd2e64_4 x = .missing ↔
      x.inScope check_f03923fd2e64_4.office check_f03923fd2e64_4.matter = .yes ∧
      allocation check_f03923fd2e64_4 x = .yes ∧ x.performed check_f03923fd2e64_4.office check_f03923fd2e64_4.matter = .no :=
  missing_iff _ _
example : tests check_f03923fd2e64_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第四条（节选）　发展改革、财政、自然资源、住房城乡建设、卫生健康、农业农村、林业草原、公安、交通运输、文化和旅游等部门按照各自职责，做好水源保护的相关工作。
职责分工事项
-/
def check_0d76753d5ac8_4 : Rule := ⟨.allocated, "发展改革、财政、自然资源、住房城乡建设、卫生健康、农业农村、林业草原、公安、交通运输、文化和旅游等部门", "做好水源保护的相关工作"⟩
theorem rule_0d76753d5ac8_4 (x : Record) :
    assess check_0d76753d5ac8_4 x = .missing ↔
      x.inScope check_0d76753d5ac8_4.office check_0d76753d5ac8_4.matter = .yes ∧
      allocation check_0d76753d5ac8_4 x = .yes ∧ x.performed check_0d76753d5ac8_4.office check_0d76753d5ac8_4.matter = .no :=
  missing_iff _ _
example : tests check_0d76753d5ac8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第五条（节选）　省、市、县人民政府教育行政部门负责本行政区域内的学校安全工作。
直接负责事项
-/
def check_343cf70ce6f5_5 : Rule := ⟨.direct, "省、市、县人民政府教育行政部门", "本行政区域内的学校安全工作"⟩
theorem rule_343cf70ce6f5_5 (x : Record) :
    assess check_343cf70ce6f5_5 x = .missing ↔
      x.inScope check_343cf70ce6f5_5.office check_343cf70ce6f5_5.matter = .yes ∧
      allocation check_343cf70ce6f5_5 x = .yes ∧ x.performed check_343cf70ce6f5_5.office check_343cf70ce6f5_5.matter = .no :=
  missing_iff _ _
example : tests check_343cf70ce6f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十六条（节选）　县级以上人民政府市场监督管理、体育行政等部门按照各自职责对体育市场进行监督管理。
职责分工事项
-/
def check_2b8f86fdb8d7_16 : Rule := ⟨.allocated, "县级以上人民政府市场监督管理、体育行政等部门", "对体育市场进行监督管理"⟩
theorem rule_2b8f86fdb8d7_16 (x : Record) :
    assess check_2b8f86fdb8d7_16 x = .missing ↔
      x.inScope check_2b8f86fdb8d7_16.office check_2b8f86fdb8d7_16.matter = .yes ∧
      allocation check_2b8f86fdb8d7_16 x = .yes ∧ x.performed check_2b8f86fdb8d7_16.office check_2b8f86fdb8d7_16.matter = .no :=
  missing_iff _ _
example : tests check_2b8f86fdb8d7_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第五条（节选）　乡人民政府负责对乡农业技术推广机构的工作计划制订与实施、经费与资产使用、工资福利与自身建设等日常行政工作的管理和领导。
直接负责事项
-/
def check_32defba479e6_5 : Rule := ⟨.direct, "乡人民政府", "对乡农业技术推广机构的工作计划制订与实施、经费与资产使用、工资福利与自身建设等日常行政工作的管理和领导"⟩
theorem rule_32defba479e6_5 (x : Record) :
    assess check_32defba479e6_5 x = .missing ↔
      x.inScope check_32defba479e6_5.office check_32defba479e6_5.matter = .yes ∧
      allocation check_32defba479e6_5 x = .yes ∧ x.performed check_32defba479e6_5.office check_32defba479e6_5.matter = .no :=
  missing_iff _ _
example : tests check_32defba479e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第二条（节选）　乡(镇)人民政府负责本行政区域内的农村土地承包经营及承包经营合同管理。
直接负责事项
-/
def check_06a8b8388e5b_2 : Rule := ⟨.direct, "乡(镇)人民政府", "本行政区域内的农村土地承包经营及承包经营合同管理"⟩
theorem rule_06a8b8388e5b_2 (x : Record) :
    assess check_06a8b8388e5b_2 x = .missing ↔
      x.inScope check_06a8b8388e5b_2.office check_06a8b8388e5b_2.matter = .yes ∧
      allocation check_06a8b8388e5b_2 x = .yes ∧ x.performed check_06a8b8388e5b_2.office check_06a8b8388e5b_2.matter = .no :=
  missing_iff _ _
example : tests check_06a8b8388e5b_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第三条（节选）　农业农村、发展改革、财政、人力资源社会保障、生态环境、住房城乡建设、交通运输、水利等有关部门按照各自职责，依法做好土地管理相关工作。
职责分工事项
-/
def check_95eea9813571_3 : Rule := ⟨.allocated, "农业农村、发展改革、财政、人力资源社会保障、生态环境、住房城乡建设、交通运输、水利等有关部门", "依法做好土地管理相关工作"⟩
theorem rule_95eea9813571_3 (x : Record) :
    assess check_95eea9813571_3 x = .missing ↔
      x.inScope check_95eea9813571_3.office check_95eea9813571_3.matter = .yes ∧
      allocation check_95eea9813571_3 x = .yes ∧ x.performed check_95eea9813571_3.office check_95eea9813571_3.matter = .no :=
  missing_iff _ _
example : tests check_95eea9813571_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四条（节选）　省、市、县有关管理部门应当按照各自职责，依法做好城乡规划的相关工作。
职责分工事项
-/
def check_13dc0411ae5a_4 : Rule := ⟨.allocated, "省、市、县有关管理部门", "依法做好城乡规划的相关工作"⟩
theorem rule_13dc0411ae5a_4 (x : Record) :
    assess check_13dc0411ae5a_4 x = .missing ↔
      x.inScope check_13dc0411ae5a_4.office check_13dc0411ae5a_4.matter = .yes ∧
      allocation check_13dc0411ae5a_4 x = .yes ∧ x.performed check_13dc0411ae5a_4.office check_13dc0411ae5a_4.matter = .no :=
  missing_iff _ _
example : tests check_13dc0411ae5a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三条（节选）　有关行政部门按照各自职责做好残疾人事业的相关工作。
职责分工事项
-/
def check_2bc7a145b9b5_3 : Rule := ⟨.allocated, "有关行政部门", "做好残疾人事业的相关工作"⟩
theorem rule_2bc7a145b9b5_3 (x : Record) :
    assess check_2bc7a145b9b5_3 x = .missing ↔
      x.inScope check_2bc7a145b9b5_3.office check_2bc7a145b9b5_3.matter = .yes ∧
      allocation check_2bc7a145b9b5_3 x = .yes ∧ x.performed check_2bc7a145b9b5_3.office check_2bc7a145b9b5_3.matter = .no :=
  missing_iff _ _
example : tests check_2bc7a145b9b5_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第四条（节选）　省交通行政主管部门负责指导全省客运出租汽车管理工作；
直接负责事项
-/
def check_88b55be550a7_4 : Rule := ⟨.direct, "省交通行政主管部门", "指导全省客运出租汽车管理工作"⟩
theorem rule_88b55be550a7_4 (x : Record) :
    assess check_88b55be550a7_4 x = .missing ↔
      x.inScope check_88b55be550a7_4.office check_88b55be550a7_4.matter = .yes ∧
      allocation check_88b55be550a7_4 x = .yes ∧ x.performed check_88b55be550a7_4.office check_88b55be550a7_4.matter = .no :=
  missing_iff _ _
example : tests check_88b55be550a7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第五条（节选）　县以上人民政府人力资源社会保障行政部门负责本行政区域内促进就业工作。
直接负责事项
-/
def check_baf4a6cf44c1_5 : Rule := ⟨.direct, "县以上人民政府人力资源社会保障行政部门", "本行政区域内促进就业工作"⟩
theorem rule_baf4a6cf44c1_5 (x : Record) :
    assess check_baf4a6cf44c1_5 x = .missing ↔
      x.inScope check_baf4a6cf44c1_5.office check_baf4a6cf44c1_5.matter = .yes ∧
      allocation check_baf4a6cf44c1_5 x = .yes ∧ x.performed check_baf4a6cf44c1_5.office check_baf4a6cf44c1_5.matter = .no :=
  missing_iff _ _
example : tests check_baf4a6cf44c1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第四条（节选）　人民政府其他有关行政主管部门按照各自职责分工，做好市政公用设施管理工作。
职责分工事项
-/
def check_af4bfef039e4_4 : Rule := ⟨.allocated, "人民政府其他有关行政主管部门", "做好市政公用设施管理工作"⟩
theorem rule_af4bfef039e4_4 (x : Record) :
    assess check_af4bfef039e4_4 x = .missing ↔
      x.inScope check_af4bfef039e4_4.office check_af4bfef039e4_4.matter = .yes ∧
      allocation check_af4bfef039e4_4 x = .yes ∧ x.performed check_af4bfef039e4_4.office check_af4bfef039e4_4.matter = .no :=
  missing_iff _ _
example : tests check_af4bfef039e4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第四条（节选）　省、市、县建设工程质量监督机构按照各自职责具体行使监督管理职能。
职责分工事项
-/
def check_9b8b0c46fd08_4 : Rule := ⟨.allocated, "省、市、县建设工程质量监督机构", "具体行使监督管理职能"⟩
theorem rule_9b8b0c46fd08_4 (x : Record) :
    assess check_9b8b0c46fd08_4 x = .missing ↔
      x.inScope check_9b8b0c46fd08_4.office check_9b8b0c46fd08_4.matter = .yes ∧
      allocation check_9b8b0c46fd08_4 x = .yes ∧ x.performed check_9b8b0c46fd08_4.office check_9b8b0c46fd08_4.matter = .no :=
  missing_iff _ _
example : tests check_9b8b0c46fd08_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第三条（节选）　其他有关行政部门在各自职责范围内做好散居少数民族权益保障工作。
职责分工事项
-/
def check_9c78eff26d9c_3 : Rule := ⟨.allocated, "其他有关行政部门", "做好散居少数民族权益保障工作"⟩
theorem rule_9c78eff26d9c_3 (x : Record) :
    assess check_9c78eff26d9c_3 x = .missing ↔
      x.inScope check_9c78eff26d9c_3.office check_9c78eff26d9c_3.matter = .yes ∧
      allocation check_9c78eff26d9c_3 x = .yes ∧ x.performed check_9c78eff26d9c_3.office check_9c78eff26d9c_3.matter = .no :=
  missing_iff _ _
example : tests check_9c78eff26d9c_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第五条（节选）　广播电视、新闻出版及其他有关部门按照各自的职责，做好与文化市场相关的管理工作。
职责分工事项
-/
def check_808fd3eea8c1_5 : Rule := ⟨.allocated, "广播电视、新闻出版及其他有关部门", "做好与文化市场相关的管理工作"⟩
theorem rule_808fd3eea8c1_5 (x : Record) :
    assess check_808fd3eea8c1_5 x = .missing ↔
      x.inScope check_808fd3eea8c1_5.office check_808fd3eea8c1_5.matter = .yes ∧
      allocation check_808fd3eea8c1_5 x = .yes ∧ x.performed check_808fd3eea8c1_5.office check_808fd3eea8c1_5.matter = .no :=
  missing_iff _ _
example : tests check_808fd3eea8c1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第五条（节选）　省、市、县旅游主管部门负责本行政区域内旅游业的指导、协调、服务和监督管理工作。
直接负责事项
-/
def check_590508e1bd80_5 : Rule := ⟨.direct, "省、市、县旅游主管部门", "本行政区域内旅游业的指导、协调、服务和监督管理工作"⟩
theorem rule_590508e1bd80_5 (x : Record) :
    assess check_590508e1bd80_5 x = .missing ↔
      x.inScope check_590508e1bd80_5.office check_590508e1bd80_5.matter = .yes ∧
      allocation check_590508e1bd80_5 x = .yes ∧ x.performed check_590508e1bd80_5.office check_590508e1bd80_5.matter = .no :=
  missing_iff _ _
example : tests check_590508e1bd80_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第五条（节选）　公安、交通运输、市场监督管理、工业和信息化、发展改革等部门在各自职责范围内，对机动车污染防治实施监督管理。
职责分工事项
-/
def check_0d77b392756f_5 : Rule := ⟨.allocated, "公安、交通运输、市场监督管理、工业和信息化、发展改革等部门", "对机动车污染防治实施监督管理"⟩
theorem rule_0d77b392756f_5 (x : Record) :
    assess check_0d77b392756f_5 x = .missing ↔
      x.inScope check_0d77b392756f_5.office check_0d77b392756f_5.matter = .yes ∧
      allocation check_0d77b392756f_5 x = .yes ∧ x.performed check_0d77b392756f_5.office check_0d77b392756f_5.matter = .no :=
  missing_iff _ _
example : tests check_0d77b392756f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第七条（节选）　各级民政部门负责指导村民委员会选举工作。
直接负责事项
-/
def check_444f7ceef8f3_7 : Rule := ⟨.direct, "各级民政部门", "指导村民委员会选举工作"⟩
theorem rule_444f7ceef8f3_7 (x : Record) :
    assess check_444f7ceef8f3_7 x = .missing ↔
      x.inScope check_444f7ceef8f3_7.office check_444f7ceef8f3_7.matter = .yes ∧
      allocation check_444f7ceef8f3_7 x = .yes ∧ x.performed check_444f7ceef8f3_7.office check_444f7ceef8f3_7.matter = .no :=
  missing_iff _ _
example : tests check_444f7ceef8f3_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第三条（节选）　科技、工商、质量技术监督等有关行政管理部门应当按照各自的职责，做好林木种子管理工作。
职责分工事项
-/
def check_ad0f5e45c51b_3 : Rule := ⟨.allocated, "科技、工商、质量技术监督等有关行政管理部门", "做好林木种子管理工作"⟩
theorem rule_ad0f5e45c51b_3 (x : Record) :
    assess check_ad0f5e45c51b_3 x = .missing ↔
      x.inScope check_ad0f5e45c51b_3.office check_ad0f5e45c51b_3.matter = .yes ∧
      allocation check_ad0f5e45c51b_3 x = .yes ∧ x.performed check_ad0f5e45c51b_3.office check_ad0f5e45c51b_3.matter = .no :=
  missing_iff _ _
example : tests check_ad0f5e45c51b_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第五条（节选）　省、市、县气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作。
直接负责事项
-/
def check_bb2b6795256d_5 : Rule := ⟨.direct, "省、市、县气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作"⟩
theorem rule_bb2b6795256d_5 (x : Record) :
    assess check_bb2b6795256d_5 x = .missing ↔
      x.inScope check_bb2b6795256d_5.office check_bb2b6795256d_5.matter = .yes ∧
      allocation check_bb2b6795256d_5 x = .yes ∧ x.performed check_bb2b6795256d_5.office check_bb2b6795256d_5.matter = .no :=
  missing_iff _ _
example : tests check_bb2b6795256d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第四条（节选）　发展改革、财政、工业和信息化、自然资源、农业农村、生态环境、交通运输、住房城乡建设等部门按照各自职责，做好水利工程管理的相关工作。
职责分工事项
-/
def check_9e757a629462_4 : Rule := ⟨.allocated, "发展改革、财政、工业和信息化、自然资源、农业农村、生态环境、交通运输、住房城乡建设等部门", "做好水利工程管理的相关工作"⟩
theorem rule_9e757a629462_4 (x : Record) :
    assess check_9e757a629462_4 x = .missing ↔
      x.inScope check_9e757a629462_4.office check_9e757a629462_4.matter = .yes ∧
      allocation check_9e757a629462_4 x = .yes ∧ x.performed check_9e757a629462_4.office check_9e757a629462_4.matter = .no :=
  missing_iff _ _
example : tests check_9e757a629462_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第五条（节选）　省、市、县水行政主管部门负责本行政区域内的水土保持工作。
直接负责事项
-/
def check_f7223c0aa50d_5 : Rule := ⟨.direct, "省、市、县水行政主管部门", "本行政区域内的水土保持工作"⟩
theorem rule_f7223c0aa50d_5 (x : Record) :
    assess check_f7223c0aa50d_5 x = .missing ↔
      x.inScope check_f7223c0aa50d_5.office check_f7223c0aa50d_5.matter = .yes ∧
      allocation check_f7223c0aa50d_5 x = .yes ∧ x.performed check_f7223c0aa50d_5.office check_f7223c0aa50d_5.matter = .no :=
  missing_iff _ _
example : tests check_f7223c0aa50d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第四条（节选）　省、市、县司法行政部门负责监督管理本行政区域的法律援助工作。
直接负责事项
-/
def check_0d78b7c20544_4 : Rule := ⟨.direct, "省、市、县司法行政部门", "监督管理本行政区域的法律援助工作"⟩
theorem rule_0d78b7c20544_4 (x : Record) :
    assess check_0d78b7c20544_4 x = .missing ↔
      x.inScope check_0d78b7c20544_4.office check_0d78b7c20544_4.matter = .yes ∧
      allocation check_0d78b7c20544_4 x = .yes ∧ x.performed check_0d78b7c20544_4.office check_0d78b7c20544_4.matter = .no :=
  missing_iff _ _
example : tests check_0d78b7c20544_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第四条（节选）　工商、质监、公安、商务、卫生、食品药品监管、畜牧等有关部门应当按照各自职责，依法对清真食品生产经营进行监督管理。
职责分工事项
-/
def check_1fad915e71b0_4 : Rule := ⟨.allocated, "工商、质监、公安、商务、卫生、食品药品监管、畜牧等有关部门", "依法对清真食品生产经营进行监督管理"⟩
theorem rule_1fad915e71b0_4 (x : Record) :
    assess check_1fad915e71b0_4 x = .missing ↔
      x.inScope check_1fad915e71b0_4.office check_1fad915e71b0_4.matter = .yes ∧
      allocation check_1fad915e71b0_4 x = .yes ∧ x.performed check_1fad915e71b0_4.office check_1fad915e71b0_4.matter = .no :=
  missing_iff _ _
example : tests check_1fad915e71b0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第五条（节选）　省渔港监督机构负责对下级渔港监督机构的业务领导、人员培训和执法人员资格的认定。
直接负责事项
-/
def check_6749f98a0a72_5 : Rule := ⟨.direct, "省渔港监督机构", "对下级渔港监督机构的业务领导、人员培训和执法人员资格的认定"⟩
theorem rule_6749f98a0a72_5 (x : Record) :
    assess check_6749f98a0a72_5 x = .missing ↔
      x.inScope check_6749f98a0a72_5.office check_6749f98a0a72_5.matter = .yes ∧
      allocation check_6749f98a0a72_5 x = .yes ∧ x.performed check_6749f98a0a72_5.office check_6749f98a0a72_5.matter = .no :=
  missing_iff _ _
example : tests check_6749f98a0a72_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第五条（节选）　林业草原主管部门负责湿地资源和湿地开发利用的监督管理、湿地生态保护修复等工作。
直接负责事项
-/
def check_bf7631348d3d_5 : Rule := ⟨.direct, "林业草原主管部门", "湿地资源和湿地开发利用的监督管理、湿地生态保护修复等工作"⟩
theorem rule_bf7631348d3d_5 (x : Record) :
    assess check_bf7631348d3d_5 x = .missing ↔
      x.inScope check_bf7631348d3d_5.office check_bf7631348d3d_5.matter = .yes ∧
      allocation check_bf7631348d3d_5 x = .yes ∧ x.performed check_bf7631348d3d_5.office check_bf7631348d3d_5.matter = .no :=
  missing_iff _ _
example : tests check_bf7631348d3d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第五条（节选）　发展改革、公安、市场监督管理、自然资源、生态环境、卫生健康等部门在各自职责范围内依法对有关煤矿安全生产工作实施监督管理。
职责分工事项
-/
def check_80cae21d12f7_5 : Rule := ⟨.allocated, "发展改革、公安、市场监督管理、自然资源、生态环境、卫生健康等部门", "依法对有关煤矿安全生产工作实施监督管理"⟩
theorem rule_80cae21d12f7_5 (x : Record) :
    assess check_80cae21d12f7_5 x = .missing ↔
      x.inScope check_80cae21d12f7_5.office check_80cae21d12f7_5.matter = .yes ∧
      allocation check_80cae21d12f7_5 x = .yes ∧ x.performed check_80cae21d12f7_5.office check_80cae21d12f7_5.matter = .no :=
  missing_iff _ _
example : tests check_80cae21d12f7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第三条（节选）　牛河梁遗址保护管理机构负责牛河梁遗址保护的日常管理工作。
直接负责事项
-/
def check_0d324779ffc9_3 : Rule := ⟨.direct, "牛河梁遗址保护管理机构", "牛河梁遗址保护的日常管理工作"⟩
theorem rule_0d324779ffc9_3 (x : Record) :
    assess check_0d324779ffc9_3 x = .missing ↔
      x.inScope check_0d324779ffc9_3.office check_0d324779ffc9_3.matter = .yes ∧
      allocation check_0d324779ffc9_3 x = .yes ∧ x.performed check_0d324779ffc9_3.office check_0d324779ffc9_3.matter = .no :=
  missing_iff _ _
example : tests check_0d324779ffc9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第五条（节选）　公安、民政、财政、市场监管、发展改革、自然资源、生态环境、人民防空、城市综合执法等有关行政管理部门应当按照各自职责，依法做好物业管理的相关工作。
职责分工事项
-/
def check_c717c743a0b1_5 : Rule := ⟨.allocated, "公安、民政、财政、市场监管、发展改革、自然资源、生态环境、人民防空、城市综合执法等有关行政管理部门", "依法做好物业管理的相关工作"⟩
theorem rule_c717c743a0b1_5 (x : Record) :
    assess check_c717c743a0b1_5 x = .missing ↔
      x.inScope check_c717c743a0b1_5.office check_c717c743a0b1_5.matter = .yes ∧
      allocation check_c717c743a0b1_5 x = .yes ∧ x.performed check_c717c743a0b1_5.office check_c717c743a0b1_5.matter = .no :=
  missing_iff _ _
example : tests check_c717c743a0b1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第四条（节选）　住房城乡建设、质量技术监督等有关部门按照各自职责，做好生活饮用水卫生安全的相关管理工作。
职责分工事项
-/
def check_cbdfd8f27e8b_4 : Rule := ⟨.allocated, "住房城乡建设、质量技术监督等有关部门", "做好生活饮用水卫生安全的相关管理工作"⟩
theorem rule_cbdfd8f27e8b_4 (x : Record) :
    assess check_cbdfd8f27e8b_4 x = .missing ↔
      x.inScope check_cbdfd8f27e8b_4.office check_cbdfd8f27e8b_4.matter = .yes ∧
      allocation check_cbdfd8f27e8b_4 x = .yes ∧ x.performed check_cbdfd8f27e8b_4.office check_cbdfd8f27e8b_4.matter = .no :=
  missing_iff _ _
example : tests check_cbdfd8f27e8b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二十六条（节选）　电信管理机构负责对电信建设工程质量的监督管理。
直接负责事项
-/
def check_d7c453eee350_26 : Rule := ⟨.direct, "电信管理机构", "对电信建设工程质量的监督管理"⟩
theorem rule_d7c453eee350_26 (x : Record) :
    assess check_d7c453eee350_26 x = .missing ↔
      x.inScope check_d7c453eee350_26.office check_d7c453eee350_26.matter = .yes ∧
      allocation check_d7c453eee350_26 x = .yes ∧ x.performed check_d7c453eee350_26.office check_d7c453eee350_26.matter = .no :=
  missing_iff _ _
example : tests check_d7c453eee350_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第五条（节选）　食品药品监管、卫生、公安等部门按照各自职责，做好畜禽产品质量安全的有关工作。
职责分工事项
-/
def check_95a90ad40c50_5 : Rule := ⟨.allocated, "食品药品监管、卫生、公安等部门", "做好畜禽产品质量安全的有关工作"⟩
theorem rule_95a90ad40c50_5 (x : Record) :
    assess check_95a90ad40c50_5 x = .missing ↔
      x.inScope check_95a90ad40c50_5.office check_95a90ad40c50_5.matter = .yes ∧
      allocation check_95a90ad40c50_5 x = .yes ∧ x.performed check_95a90ad40c50_5.office check_95a90ad40c50_5.matter = .no :=
  missing_iff _ _
example : tests check_95a90ad40c50_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第六条（节选）　发展改革、科技、工业和信息化、公安、司法行政、财政、商务、海关等部门按照各自职责，做好知识产权保护相关工作。
职责分工事项
-/
def check_250f920bf3a6_6 : Rule := ⟨.allocated, "发展改革、科技、工业和信息化、公安、司法行政、财政、商务、海关等部门", "做好知识产权保护相关工作"⟩
theorem rule_250f920bf3a6_6 (x : Record) :
    assess check_250f920bf3a6_6 x = .missing ↔
      x.inScope check_250f920bf3a6_6.office check_250f920bf3a6_6.matter = .yes ∧
      allocation check_250f920bf3a6_6 x = .yes ∧ x.performed check_250f920bf3a6_6.office check_250f920bf3a6_6.matter = .no :=
  missing_iff _ _
example : tests check_250f920bf3a6_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第四条（节选）　县级以上人民政府自然资源、交通运输、农业农村、水利、林业草原等有关部门按照各自职责，依法做好石油勘探开发环境保护的监督管理工作。
职责分工事项
-/
def check_3003a132e844_4 : Rule := ⟨.allocated, "县级以上人民政府自然资源、交通运输、农业农村、水利、林业草原等有关部门", "依法做好石油勘探开发环境保护的监督管理工作"⟩
theorem rule_3003a132e844_4 (x : Record) :
    assess check_3003a132e844_4 x = .missing ↔
      x.inScope check_3003a132e844_4.office check_3003a132e844_4.matter = .yes ∧
      allocation check_3003a132e844_4 x = .yes ∧ x.performed check_3003a132e844_4.office check_3003a132e844_4.matter = .no :=
  missing_iff _ _
example : tests check_3003a132e844_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第五条（节选）　省、市、县人民政府科技行政部门负责本行政区域内科技创新工作的统筹协调、指导服务和监督管理。
直接负责事项
-/
def check_7cb127f765c1_5 : Rule := ⟨.direct, "省、市、县人民政府科技行政部门", "本行政区域内科技创新工作的统筹协调、指导服务和监督管理"⟩
theorem rule_7cb127f765c1_5 (x : Record) :
    assess check_7cb127f765c1_5 x = .missing ↔
      x.inScope check_7cb127f765c1_5.office check_7cb127f765c1_5.matter = .yes ∧
      allocation check_7cb127f765c1_5 x = .yes ∧ x.performed check_7cb127f765c1_5.office check_7cb127f765c1_5.matter = .no :=
  missing_iff _ _
example : tests check_7cb127f765c1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第七条（节选）　省、市、县人民政府各有关部门应当按照各自职责，共同做好老年人权益保障工作。
职责分工事项
-/
def check_02b3454c6206_7 : Rule := ⟨.allocated, "省、市、县人民政府各有关部门", "共同做好老年人权益保障工作"⟩
theorem rule_02b3454c6206_7 (x : Record) :
    assess check_02b3454c6206_7 x = .missing ↔
      x.inScope check_02b3454c6206_7.office check_02b3454c6206_7.matter = .yes ∧
      allocation check_02b3454c6206_7 x = .yes ∧ x.performed check_02b3454c6206_7.office check_02b3454c6206_7.matter = .no :=
  missing_iff _ _
example : tests check_02b3454c6206_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五条（节选）　发展改革、科技、工业和信息化、财政、自然资源、农业农村、商务、国有资产监管等行政部门在各自职责范围内，做好职业教育有关工作。
职责分工事项
-/
def check_b0b24fbeb586_5 : Rule := ⟨.allocated, "发展改革、科技、工业和信息化、财政、自然资源、农业农村、商务、国有资产监管等行政部门", "做好职业教育有关工作"⟩
theorem rule_b0b24fbeb586_5 (x : Record) :
    assess check_b0b24fbeb586_5 x = .missing ↔
      x.inScope check_b0b24fbeb586_5.office check_b0b24fbeb586_5.matter = .yes ∧
      allocation check_b0b24fbeb586_5 x = .yes ∧ x.performed check_b0b24fbeb586_5.office check_b0b24fbeb586_5.matter = .no :=
  missing_iff _ _
example : tests check_b0b24fbeb586_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第六条（节选）　县级以上人民政府有关部门在各自职责范围内负责节能监督管理工作。
职责分工事项
-/
def check_4aae65160395_6 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责节能监督管理工作"⟩
theorem rule_4aae65160395_6 (x : Record) :
    assess check_4aae65160395_6 x = .missing ↔
      x.inScope check_4aae65160395_6.office check_4aae65160395_6.matter = .yes ∧
      allocation check_4aae65160395_6 x = .yes ∧ x.performed check_4aae65160395_6.office check_4aae65160395_6.matter = .no :=
  missing_iff _ _
example : tests check_4aae65160395_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第五条（节选）　省、市、县司法行政部门负责行政执法的综合协调和督促指导工作。
直接负责事项
-/
def check_3c0159d4cd24_5 : Rule := ⟨.direct, "省、市、县司法行政部门", "行政执法的综合协调和督促指导工作"⟩
theorem rule_3c0159d4cd24_5 (x : Record) :
    assess check_3c0159d4cd24_5 x = .missing ↔
      x.inScope check_3c0159d4cd24_5.office check_3c0159d4cd24_5.matter = .yes ∧
      allocation check_3c0159d4cd24_5 x = .yes ∧ x.performed check_3c0159d4cd24_5.office check_3c0159d4cd24_5.matter = .no :=
  missing_iff _ _
example : tests check_3c0159d4cd24_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第六条（节选）　出入境边防检查机关负责对口岸限定区域实施管理。
直接负责事项
-/
def check_3f707828146f_6 : Rule := ⟨.direct, "出入境边防检查机关", "对口岸限定区域实施管理"⟩
theorem rule_3f707828146f_6 (x : Record) :
    assess check_3f707828146f_6 x = .missing ↔
      x.inScope check_3f707828146f_6.office check_3f707828146f_6.matter = .yes ∧
      allocation check_3f707828146f_6 x = .yes ∧ x.performed check_3f707828146f_6.office check_3f707828146f_6.matter = .no :=
  missing_iff _ _
example : tests check_3f707828146f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第五条（节选）　发展改革、公安、国家安全、财政、自然资源、住房和城乡建设、交通运输、民航、铁路、海关、市场监督管理等部门依照各自职责，做好促进邮政业发展的相关工作。
职责分工事项
-/
def check_d654b16c1caf_5 : Rule := ⟨.allocated, "发展改革、公安、国家安全、财政、自然资源、住房和城乡建设、交通运输、民航、铁路、海关、市场监督管理等部门", "做好促进邮政业发展的相关工作"⟩
theorem rule_d654b16c1caf_5 (x : Record) :
    assess check_d654b16c1caf_5 x = .missing ↔
      x.inScope check_d654b16c1caf_5.office check_d654b16c1caf_5.matter = .yes ∧
      allocation check_d654b16c1caf_5 x = .yes ∧ x.performed check_d654b16c1caf_5.office check_d654b16c1caf_5.matter = .no :=
  missing_iff _ _
example : tests check_d654b16c1caf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第五条（节选）　省、市、县交通运输主管部门负责本行政区域内地方铁路行业管理工作。
直接负责事项
-/
def check_6c13638bc8ac_5 : Rule := ⟨.direct, "省、市、县交通运输主管部门", "本行政区域内地方铁路行业管理工作"⟩
theorem rule_6c13638bc8ac_5 (x : Record) :
    assess check_6c13638bc8ac_5 x = .missing ↔
      x.inScope check_6c13638bc8ac_5.office check_6c13638bc8ac_5.matter = .yes ∧
      allocation check_6c13638bc8ac_5 x = .yes ∧ x.performed check_6c13638bc8ac_5.office check_6c13638bc8ac_5.matter = .no :=
  missing_iff _ _
example : tests check_6c13638bc8ac_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第六条（节选）　接到报告的铁路运输企业、接到举报的部门应当根据各自职责及时处理。
职责分工事项
-/
def check_6c13638bc8ac_6 : Rule := ⟨.allocated, "接到报告的铁路运输企业、接到举报的部门", "及时处理"⟩
theorem rule_6c13638bc8ac_6 (x : Record) :
    assess check_6c13638bc8ac_6 x = .missing ↔
      x.inScope check_6c13638bc8ac_6.office check_6c13638bc8ac_6.matter = .yes ∧
      allocation check_6c13638bc8ac_6 x = .yes ∧ x.performed check_6c13638bc8ac_6.office check_6c13638bc8ac_6.matter = .no :=
  missing_iff _ _
example : tests check_6c13638bc8ac_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第七条（节选）　公安、网络信息管理、财政、市场监督管理等有关部门按照各自职责共同做好金融风险防范和处置工作。
职责分工事项
-/
def check_319c27a2b260_7 : Rule := ⟨.allocated, "公安、网络信息管理、财政、市场监督管理等有关部门", "共同做好金融风险防范和处置工作"⟩
theorem rule_319c27a2b260_7 (x : Record) :
    assess check_319c27a2b260_7 x = .missing ↔
      x.inScope check_319c27a2b260_7.office check_319c27a2b260_7.matter = .yes ∧
      allocation check_319c27a2b260_7 x = .yes ∧ x.performed check_319c27a2b260_7.office check_319c27a2b260_7.matter = .no :=
  missing_iff _ _
example : tests check_319c27a2b260_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第四条（节选）　省、市、县人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作。
直接负责事项
-/
def check_9b485d3d8e26_4 : Rule := ⟨.direct, "省、市、县人民政府抗震救灾指挥机构", "统一领导、指挥和协调本行政区域的抗震救灾工作"⟩
theorem rule_9b485d3d8e26_4 (x : Record) :
    assess check_9b485d3d8e26_4 x = .missing ↔
      x.inScope check_9b485d3d8e26_4.office check_9b485d3d8e26_4.matter = .yes ∧
      allocation check_9b485d3d8e26_4 x = .yes ∧ x.performed check_9b485d3d8e26_4.office check_9b485d3d8e26_4.matter = .no :=
  missing_iff _ _
example : tests check_9b485d3d8e26_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第六条（节选）　省、市、县文化主管部门负责本行政区域内非物质文化遗产的保护和监督管理工作。
直接负责事项
-/
def check_2465e5b3a339_6 : Rule := ⟨.direct, "省、市、县文化主管部门", "本行政区域内非物质文化遗产的保护和监督管理工作"⟩
theorem rule_2465e5b3a339_6 (x : Record) :
    assess check_2465e5b3a339_6 x = .missing ↔
      x.inScope check_2465e5b3a339_6.office check_2465e5b3a339_6.matter = .yes ∧
      allocation check_2465e5b3a339_6 x = .yes ∧ x.performed check_2465e5b3a339_6.office check_2465e5b3a339_6.matter = .no :=
  missing_iff _ _
example : tests check_2465e5b3a339_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第四条（节选）　高速公路沿线各级公安交通管理部门负责本辖区高速公路交通安全的监督管理工作。
直接负责事项
-/
def check_8f1a263e830b_4 : Rule := ⟨.direct, "高速公路沿线各级公安交通管理部门", "本辖区高速公路交通安全的监督管理工作"⟩
theorem rule_8f1a263e830b_4 (x : Record) :
    assess check_8f1a263e830b_4 x = .missing ↔
      x.inScope check_8f1a263e830b_4.office check_8f1a263e830b_4.matter = .yes ∧
      allocation check_8f1a263e830b_4 x = .yes ∧ x.performed check_8f1a263e830b_4.office check_8f1a263e830b_4.matter = .no :=
  missing_iff _ _
example : tests check_8f1a263e830b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第五条（节选）　农业农村部门负责黑土地质量管理相关工作。
直接负责事项
-/
def check_84b33b841b09_5 : Rule := ⟨.direct, "农业农村部门", "黑土地质量管理相关工作"⟩
theorem rule_84b33b841b09_5 (x : Record) :
    assess check_84b33b841b09_5 x = .missing ↔
      x.inScope check_84b33b841b09_5.office check_84b33b841b09_5.matter = .yes ∧
      allocation check_84b33b841b09_5 x = .yes ∧ x.performed check_84b33b841b09_5.office check_84b33b841b09_5.matter = .no :=
  missing_iff _ _
example : tests check_84b33b841b09_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
