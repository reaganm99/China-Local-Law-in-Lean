import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第二十四条（节选）　因生源不足、办学条件不符合标准、教学质量低等原因，需要撤销或者合并学校的，由县级人民政府教育主管部门按照就近入学、相对集中和优化资源配置的原则提出方案，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_2df52d3c7884_24 : Rule := ⟨"因生源不足、办学条件不符合标准、教学质量低等原因，需要撤销或者合并学校的，由县级人民政府教育主管部门按照就近入学、相对集中和优化资源配置的原则提出方案，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_2df52d3c7884_24 (e : Evidence) : review check_2df52d3c7884_24 e = .met ↔ inOrder check_2df52d3c7884_24 e :=
  ordered_iff check_2df52d3c7884_24 e
example : tests check_2df52d3c7884_24 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府住房城乡建设部门应当根据城市更新专项规划或者片区策划方案，组织编制城市更新年度计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_17ff11528cde_12 : Rule := ⟨"设区的市、县（市、区）人民政府住房城乡建设部门应当根据城市更新专项规划或者片区策划方案，组织编制城市更新年度计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_17ff11528cde_12 (e : Evidence) : review check_17ff11528cde_12 e = .met ↔ inOrder check_17ff11528cde_12 e :=
  ordered_iff check_17ff11528cde_12 e
example : tests check_17ff11528cde_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第四条（节选）　林产品名录由省人民政府林业主管部门商省人民政府农业农村、市场监督管理等部门提出，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_cf7acbb8e847_4 : Rule := ⟨"林产品名录由省人民政府林业主管部门商省人民政府农业农村、市场监督管理等部门提出，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_cf7acbb8e847_4 (e : Evidence) : review check_cf7acbb8e847_4 e = .met ↔ inOrder check_cf7acbb8e847_4 e :=
  ordered_iff check_cf7acbb8e847_4 e
example : tests check_cf7acbb8e847_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第十六条（节选）　具体补偿标准由省人民政府林业、国土、财政和价格主管部门拟订，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_793c1186639c_16 : Rule := ⟨"具体补偿标准由省人民政府林业、国土、财政和价格主管部门拟订，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_793c1186639c_16 (e : Evidence) : review check_793c1186639c_16 e = .met ↔ inOrder check_793c1186639c_16 e :=
  ordered_iff check_793c1186639c_16 e
example : tests check_793c1186639c_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第九条（节选）　武夷山国家公园管理机构根据总体规划和保护管理要求，编制生态保护修复、调查监测和社区发展等专项工作实施方案，报省人民政府批准后组织实施。
报批后单项程序核对
-/
def check_48e7f3ed55fa_9 : Rule := ⟨"武夷山国家公园管理机构根据总体规划和保护管理要求，编制生态保护修复、调查监测和社区发展等专项工作实施方案，", "报", "省人民政府", .approval, .organize, none⟩
theorem rule_48e7f3ed55fa_9 (e : Evidence) : review check_48e7f3ed55fa_9 e = .met ↔ inOrder check_48e7f3ed55fa_9 e :=
  ordered_iff check_48e7f3ed55fa_9 e
example : tests check_48e7f3ed55fa_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十二条（节选）　重要河段按河道管理权限由河道主管机关会同有关部门编制岸线利用规划，报同级人民政府批准后执行。
报批后单项程序核对
-/
def check_228549236539_22 : Rule := ⟨"重要河段按河道管理权限由河道主管机关会同有关部门编制岸线利用规划，", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_228549236539_22 (e : Evidence) : review check_228549236539_22 e = .met ↔ inOrder check_228549236539_22 e :=
  ordered_iff check_228549236539_22 e
example : tests check_228549236539_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第九条（节选）　县级以上人民政府自然资源主管部门会同本级人民政府发展改革等部门，根据国家和上一级人民政府的基础测绘规划和本行政区域的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_7233263cad29_9 : Rule := ⟨"县级以上人民政府自然资源主管部门会同本级人民政府发展改革等部门，根据国家和上一级人民政府的基础测绘规划和本行政区域的实际情况，组织编制本行政区域的基础测绘规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_7233263cad29_9 (e : Evidence) : review check_7233263cad29_9 e = .met ↔ inOrder check_7233263cad29_9 e :=
  ordered_iff check_7233263cad29_9 e
example : tests check_7233263cad29_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十三条（节选）　乡（镇）行政区域界线和街道管辖范围的标准画法图，由省人民政府民政、自然资源主管部门拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_7233263cad29_13 : Rule := ⟨"乡（镇）行政区域界线和街道管辖范围的标准画法图，由省人民政府民政、自然资源主管部门拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_7233263cad29_13 (e : Evidence) : review check_7233263cad29_13 e = .met ↔ inOrder check_7233263cad29_13 e :=
  ordered_iff check_7233263cad29_13 e
example : tests check_7233263cad29_13 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十条（节选）　省人民政府地质矿产主管部门根据国家矿产资源规划组织编制本省矿产资源规划，经省人民政府审核同意，报国务院地质矿产主管部门批准后实施。
报批后单项程序核对
-/
def check_bf45389dc0e3_10 : Rule := ⟨"省人民政府地质矿产主管部门根据国家矿产资源规划组织编制本省矿产资源规划，经省人民政府审核同意，", "报", "国务院地质矿产主管部门", .approval, .implement, none⟩
theorem rule_bf45389dc0e3_10 (e : Evidence) : review check_bf45389dc0e3_10 e = .met ↔ inOrder check_bf45389dc0e3_10 e :=
  ordered_iff check_bf45389dc0e3_10 e
example : tests check_bf45389dc0e3_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第五条（节选）　县（市、区）人民政府自然资源主管部门应当会同有关部门，按照本省矿产资源总体规划，在保护生态环境和自然景观的前提下，根据经济建设和社会发展的需要，拟定本行政区域内的采石取土规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_def7f30fb3e0_5 : Rule := ⟨"县（市、区）人民政府自然资源主管部门应当会同有关部门，按照本省矿产资源总体规划，在保护生态环境和自然景观的前提下，根据经济建设和社会发展的需要，拟定本行政区域内的采石取土规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_def7f30fb3e0_5 (e : Evidence) : review check_def7f30fb3e0_5 e = .met ↔ inOrder check_def7f30fb3e0_5 e :=
  ordered_iff check_def7f30fb3e0_5 e
example : tests check_def7f30fb3e0_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第八条（节选）　县级以上人民政府负责管理地震工作的部门或者机构应当会同同级有关部门，根据上一级防震减灾规划和本行政区域的实际情况，组织编制本行政区域的防震减灾规划，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_ee0c0e3e8790_8 : Rule := ⟨"县级以上人民政府负责管理地震工作的部门或者机构应当会同同级有关部门，根据上一级防震减灾规划和本行政区域的实际情况，组织编制本行政区域的防震减灾规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_ee0c0e3e8790_8 (e : Evidence) : review check_ee0c0e3e8790_8 e = .met ↔ inOrder check_ee0c0e3e8790_8 e :=
  ordered_iff check_ee0c0e3e8790_8 e
example : tests check_ee0c0e3e8790_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十九条（节选）　具体标准由省生态环境主管部门会同同级市场监督管理等部门制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_ec50cc93b5b7_39 : Rule := ⟨"具体标准由省生态环境主管部门会同同级市场监督管理等部门制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_ec50cc93b5b7_39 (e : Evidence) : review check_ec50cc93b5b7_39 e = .met ↔ inOrder check_ec50cc93b5b7_39 e :=
  ordered_iff check_ec50cc93b5b7_39 e
example : tests check_ec50cc93b5b7_39 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
