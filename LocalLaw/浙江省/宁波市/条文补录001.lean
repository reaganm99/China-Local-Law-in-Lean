import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文
第二十七条　从事专利服务的机构违反本条例第二十二条规定的，由市管理专利工作的部门没收违法所得，并处以违法所得一至三倍的罚款；没有违法所得的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_459260f1d5f9_27 := inBand 200000 2000000
theorem rule_459260f1d5f9_27 (fen : Nat) :
    check_459260f1d5f9_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_459260f1d5f9_27 199999, check_459260f1d5f9_27 200000, check_459260f1d5f9_27 2000000, check_459260f1d5f9_27 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文
第十四条　承办单位对代表建议、批评和意见应当及时研究。对不属于本单位职责范围内的代表建议、批评和意见，应当在收到之日起十日内，向交办机构说明情况，经交办机构同意后退回，不得滞留、延误和自行转办。交办机构应当及时重新确定承办单位并交办。
日数余量 · 「十日内」
-/
def check_254a9fbecb2d_14 := remaining .day 10
theorem rule_254a9fbecb2d_14 (used : Nat) :
    (∃ r : Int, check_254a9fbecb2d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_254a9fbecb2d_14 .day 9, check_254a9fbecb2d_14 .day 10, check_254a9fbecb2d_14 .day 11, check_254a9fbecb2d_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文
第三十二条　违反本条例，有下列情形之一的，由所在地县（市）区司法行政机关责令改正：
（一）人民调解委员会的设立、变更不符合规定的；
（二）人民调解委员会的名称、标识或者印章不符合规定的；
（三）不符合法律、法规规定的其他行为。
任一情形 · 「违反本条例，有下列情形之一的，由所在地县（市）区司法行政机关责令改正：」
-/
def check_059b6c9e0ed7_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_059b6c9e0ed7_32 (x1 x2 x3 : Bool) :
    check_059b6c9e0ed7_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_059b6c9e0ed7_32, and_assoc]
example : (check_059b6c9e0ed7_32 false false false, check_059b6c9e0ed7_32 false false true, check_059b6c9e0ed7_32 true false false) =
    (false, true, true) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第十条　协商代表产生后，应当于五个工作日内在有关企业公布。
工作日数余量 · 「五个工作日内」
-/
def check_724d51797d69_10 := remaining .workday 5
theorem rule_724d51797d69_10 (used : Nat) :
    (∃ r : Int, check_724d51797d69_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_724d51797d69_10 .workday 4, check_724d51797d69_10 .workday 5, check_724d51797d69_10 .workday 6, check_724d51797d69_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第十四条　工资集体协商的任何一方以书面形式向对方提出工资集体协商要求，另一方不得拒绝，并应当在收到书面要求之日起十个工作日内予以书面答复，商定协商的时间和内容。
工作日数余量 · 「十个工作日内」
-/
def check_724d51797d69_14 := remaining .workday 10
theorem rule_724d51797d69_14 (used : Nat) :
    (∃ r : Int, check_724d51797d69_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_724d51797d69_14 .workday 9, check_724d51797d69_14 .workday 10, check_724d51797d69_14 .workday 11, check_724d51797d69_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第十六条　工资集体协商主要采取协商会议的形式。双方首席代表轮流担任协商会议执行主席，首次协商会议执行主席，由协商提出方首席代表担任。协商会议执行主席负责召集、主持会议，并对协商过程中发生的问题提出处理建议。协商双方应当按照双方确定的程序协商相关事项，发表意见、建议。
协商双方应当在协商会议开始之日起三十个工作日内完成协商。
工作日数余量 · 「三十个工作日内」
-/
def check_724d51797d69_16 := remaining .workday 30
theorem rule_724d51797d69_16 (used : Nat) :
    (∃ r : Int, check_724d51797d69_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_724d51797d69_16 .workday 29, check_724d51797d69_16 .workday 30, check_724d51797d69_16 .workday 31, check_724d51797d69_16 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第二十条　协商形成的工资集体协议草案，应当在十五个工作日内提交职工代表大会或者职工大会讨论。工资集体协议草案经讨论通过后，由双方首席代表签字。
市人力资源和社会保障主管部门应当制定工资集体协议示范文本，并向社会公布。制定该示范文本应当征求市总工会、有关部门和企业代表组织的意见。
工作日数余量 · 「十五个工作日内」
-/
def check_724d51797d69_20 := remaining .workday 15
theorem rule_724d51797d69_20 (used : Nat) :
    (∃ r : Int, check_724d51797d69_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_724d51797d69_20 .workday 14, check_724d51797d69_20 .workday 15, check_724d51797d69_20 .workday 16, check_724d51797d69_20 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第二十一条　协商双方不得有下列行为：
（一）威胁或者利诱对方协商代表；
（二）提供虚假信息；
（三）故意拖延协商进程；
（四）扰乱企业正常生产经营和社会公共秩序；
（五）违反法律、法规规定的其他行为。
禁止行为 · 「协商双方不得有下列行为：」
-/
def check_724d51797d69_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_724d51797d69_21 (x1 x2 x3 x4 x5 : Bool) :
    check_724d51797d69_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_724d51797d69_21, and_assoc]
example : (check_724d51797d69_21 false false false false false, check_724d51797d69_21 false false false false true, check_724d51797d69_21 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第三十四条　企业方应当在工资集体协议签订或者变更之日起十日内，将工资集体协议文本、说明以及其他相关材料报送有管辖权的人力资源和社会保障主管部门。
企业工会应当督促企业按时报送相关资料，企业不按照规定报送的，人力资源和社会保障主管部门应当责令其改正。
日数余量 · 「十日内」
-/
def check_724d51797d69_34 := remaining .day 10
theorem rule_724d51797d69_34 (used : Nat) :
    (∃ r : Int, check_724d51797d69_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_724d51797d69_34 .day 9, check_724d51797d69_34 .day 10, check_724d51797d69_34 .day 11, check_724d51797d69_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文
第四十五条　本条例自2014年5月1日起施行。
施行日 · 「本条例自2014年5月1日起施行。」
-/
def check_724d51797d69_45 := reached 20140501
theorem rule_724d51797d69_45 (d : Nat) (h : check_724d51797d69_45 d) (later : Nat) (le : d ≤ later) :
    check_724d51797d69_45 later := reached_later h le
example : ¬ check_724d51797d69_45 20140430 ∧ check_724d51797d69_45 20140501 := by
  unfold check_724d51797d69_45 reached
  decide

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文
第二十条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_5bdcca577067_20 := reached 20230501
theorem rule_5bdcca577067_20 (d : Nat) (h : check_5bdcca577067_20 d) (later : Nat) (le : d ≤ later) :
    check_5bdcca577067_20 later := reached_later h le
example : ¬ check_5bdcca577067_20 20230430 ∧ check_5bdcca577067_20 20230501 := by
  unfold check_5bdcca577067_20 reached
  decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第八条　物业管理区域的划分确定应当遵循规划优先、功能完善、物权清晰、相对集中、便于管理的原则。
自然资源和规划部门在审查住宅建设工程设计方案时，应当征求区（县、市）物业主管部门对物业共用设施设备和物业服务用房配置的意见。
建设单位申请办理住宅建设工程规划许可证，应当同时向区（县、市）物业主管部门申请划分确定物业管理区域。区（县、市）物业主管部门应当自收到申请之日起三十日内，会同自然资源和规划部门、镇（乡）人民政府、街道办事处，根据住宅小区建设用地宗地范围、共用设施设备配置、建筑规模、社区建设等因素划分确定。划分确定物业管理区域时，应当征求所在地居（村）民委员会的意见。
非住宅物业与住宅物业拥有共同的配套设施设备的，非住宅物业应当纳入该住宅小区物业管理区域。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_b4d71d310d83_8 := remaining .day 30
theorem rule_b4d71d310d83_8 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b4d71d310d83_8 .day 29, check_b4d71d310d83_8 .day 30, check_b4d71d310d83_8 .day 31, check_b4d71d310d83_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第九条　已划分确定的物业管理区域不得擅自调整。具有下列情形之一的，经业主大会决定，业主委员会可以向所在地的区（县、市）物业主管部门提出调整物业管理区域的申请：
（一）因河道、道路等物理分割或者历史原因、分期开发以及其他生活习惯形成两个以上相对独立区域，配套设施设备、物业服务办公用房可以分割且符合规划配置相关条件的；
（二）规模较小的物业管理区域与毗邻物业管理区域合并的。
申请调整物业管理区域的，应当提交物业管理区域调整方案、物业服务用房和设施设备维护管理责任分配方案、业主大会决定等材料。所在地的区（县、市）物业主管部门应当自收到相关材料之日起三十日内，会同镇（乡）人民政府、街道办事处和居（村）民委员会，依照前款和本条例第八条第一款的规定，作出是否调整物业管理区域的决定。决定不予调整的，应当说明理由和依据。
日数余量 · 「自收到相关材料之日起三十日内」
-/
def check_b4d71d310d83_9 := remaining .day 30
theorem rule_b4d71d310d83_9 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b4d71d310d83_9 .day 29, check_b4d71d310d83_9 .day 30, check_b4d71d310d83_9 .day 31, check_b4d71d310d83_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第十五条　物业管理区域内依法配建的人民防空工程，由相关法律、法规规定的管理单位承担维护管理责任。
人民防空工程管理单位委托物业服务企业承担维护管理责任的，应当与受委托的物业服务企业订立维护管理协议，并自协议订立之日起三十日内报送区（县、市）人民防空主管部门备案。
人民防空工程不得出售、附赠，平时用于停车的，应当在实地标注并向全体业主开放。停车位出租的，租赁合同期限不得超过一年。
日数余量 · 「自协议订立之日起三十日内」
-/
def check_b4d71d310d83_15 := remaining .day 30
theorem rule_b4d71d310d83_15 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b4d71d310d83_15 .day 29, check_b4d71d310d83_15 .day 30, check_b4d71d310d83_15 .day 31, check_b4d71d310d83_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第二十条　筹备组由业主、镇（乡）人民政府、街道办事处、建设单位、社区党组织、居（村）民委员会的代表等组成。筹备组组长由镇（乡）人民政府、街道办事处确定。建设单位未派员参加筹备组的，不妨碍筹备组的成立。
筹备组成员名单应当自筹备组成立之日起三日内在物业管理区域内公共信息宣传栏等显著位置公示。业主对筹备组成员有异议的，由镇（乡）人民政府、街道办事处协调处理。
日数余量 · 「自筹备组成立之日起三日内」
-/
def check_b4d71d310d83_20 := remaining .day 3
theorem rule_b4d71d310d83_20 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b4d71d310d83_20 .day 2, check_b4d71d310d83_20 .day 3, check_b4d71d310d83_20 .day 4, check_b4d71d310d83_20 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第二十二条　筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
首次业主大会会议应当审议通过业主大会议事规则、管理规约，并选举产生业主委员会成员。
业主大会议事规则应当对业主大会的议事事项、议事方式、表决程序和业主委员会的组成、任期及其会议召开等作出约定。
管理规约应当对物业管理区域内有关物业的使用和管理维护、环境卫生和秩序的管理、房屋装修和外观维护、物业管理相关费用分担方式、业主应当履行的义务、违反管理规约应当承担的责任等事项作出约定。管理规约应当尊重社会公德，不得违反法律、法规或者损害社会公共利益。
业主大会议事规则、管理规约示范文本，由市人民政府制定，并向社会公布。
日数余量 · 「自成立之日起九十日内」
-/
def check_b4d71d310d83_22 := remaining .day 90
theorem rule_b4d71d310d83_22 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_b4d71d310d83_22 .day 89, check_b4d71d310d83_22 .day 90, check_b4d71d310d83_22 .day 91, check_b4d71d310d83_22 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第二十三条　业主委员会应当自选举产生之日起三十日内，将业主大会决定和会议记录、业主大会议事规则、管理规约和业主委员会成员名单、联系方式、职责分工等材料报送所在地的镇（乡）人民政府、街道办事处备案。
镇（乡）人民政府、街道办事处应当对依法选举产生的业主委员会出具业主大会、业主委员会备案证明，并解散筹备组。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_b4d71d310d83_23 := remaining .day 30
theorem rule_b4d71d310d83_23 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b4d71d310d83_23 .day 29, check_b4d71d310d83_23 .day 30, check_b4d71d310d83_23 .day 31, check_b4d71d310d83_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第三十三条　业主委员会会议由主任或者主任委托的副主任召集，召开会议时应当有过半数的成员参加，业主委员会成员不得委托他人参会。社区党组织可以派代表列席业主委员会会议。
业主委员会需要讨论、决定的事项应当于会议召开三日前向全体业主公开，听取业主、物业使用人和居（村）民委员会的意见、建议。
业主委员会作出决定，应当经全体成员过半数同意。会议结束后三日内，业主委员会应当将会议情况和作出的决定，在物业管理区域内公共信息宣传栏等显著位置向全体业主公开。
日数余量 · 「三日内」
-/
def check_b4d71d310d83_33 := remaining .day 3
theorem rule_b4d71d310d83_33 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b4d71d310d83_33 .day 2, check_b4d71d310d83_33 .day 3, check_b4d71d310d83_33 .day 4, check_b4d71d310d83_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第三十四条　业主委员会及其成员不得有下列行为：
（一）违反业主大会议事规则，阻挠、妨碍业主大会行使职权，拒不执行业主大会决定；业主委员会成员无故不参加业主委员会会议，拒不执行业主委员会决定；
（二）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（三）不与业主大会选聘的物业服务企业订立物业服务合同，或者擅自修改物业服务合同；
（四）擅自以出借、设定担保、改变用途等方式处置、挪用、侵占物业共用部位、共用设施设备及其经营收益；
（五）与物业服务企业以及其他相关利益主体进行可能影响其公正履行职责的经济往来或者利益交换；
（六）违规使用业主大会、业主委员会印章；
（七）违规泄露、公开业主信息；
（八）拒不执行镇（乡）人民政府、街道办事处和有关主管部门物业管理整改要求或者人民法院裁判；
（九）不依法履行职责或者侵害业主合法权益的其他行为。
禁止行为 · 「业主委员会及其成员不得有下列行为：」
-/
def check_b4d71d310d83_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_b4d71d310d83_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_b4d71d310d83_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_b4d71d310d83_34, and_assoc]
example : (check_b4d71d310d83_34 false false false false false false false false false, check_b4d71d310d83_34 false false false false false false false false true, check_b4d71d310d83_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第三十六条　业主委员会应当在任期届满六十日前组织召开业主大会会议进行换届选举，并向所在地的镇（乡）人民政府、街道办事处提交换届选举书面报告。镇（乡）人民政府、街道办事处应当派员指导。
业主委员会未按期组织换届选举或者业主委员会任期内成员人数不足总数的二分之一时，镇（乡）人民政府、街道办事处应当参照本条例第十九条、第二十条有关规定成立换届选举小组，指导业主在业主委员会任期届满前完成换届选举。换届选举小组产生至新一届业主委员会选举产生期间，业主委员会不得就选聘、解聘物业服务企业等共同决定事项组织召开业主大会会议。
业主委员会应当自换届选举小组成立之日起十日内，将其保管的有关财务凭证、业主名册、会议记录、印章等移交镇（乡）人民政府、街道办事处保管。新一届业主委员会选举产生后，镇（乡）人民政府、街道办事处应当将保管的物品及时移交。
日数余量 · 「自换届选举小组成立之日起十日内」
-/
def check_b4d71d310d83_36 := remaining .day 10
theorem rule_b4d71d310d83_36 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b4d71d310d83_36 .day 9, check_b4d71d310d83_36 .day 10, check_b4d71d310d83_36 .day 11, check_b4d71d310d83_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第四十八条　业主委员会应当与业主大会选聘的物业服务企业订立物业服务合同，并自物业服务合同订立之日起十日内向全体业主公布。
物业服务合同应当对服务事项、服务质量、服务期限、收费标准和收费方式、服务交接、专项维修资金和物业服务用房的使用管理，规划建筑用地内、围护或者围墙外与市政设施相连的业主共有场地管理等内容进行约定。物业服务合同约定的服务期限一般不超过五年。物业服务合同示范文本，由市物业主管部门会同有关主管部门制定，并向社会公布。
物业服务企业应当自订立或者变更之日起十五日内，将物业服务合同报送区（县、市）物业主管部门备案。
业主大会也可以决定委托其他管理人实施物业服务或者自行管理。委托其他管理人的，参照本条例有关物业服务企业实施物业服务的规定。自行管理的，应当将执行机构、管理方案、收费标准和管理期限等内容提交业主大会会议表决。
日数余量 · 「自物业服务合同订立之日起十日内」
-/
def check_b4d71d310d83_48 := remaining .day 10
theorem rule_b4d71d310d83_48 (used : Nat) :
    (∃ r : Int, check_b4d71d310d83_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b4d71d310d83_48 .day 9, check_b4d71d310d83_48 .day 10, check_b4d71d310d83_48 .day 11, check_b4d71d310d83_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第六十一条　物业管理区域内禁止下列行为：
（一）违反法律、法规和设计要求，破坏房屋结构、危害房屋使用安全；
（二）违法改变物业的规划用途，违法搭建建筑物、构筑物、超标准雨棚，违法改变房屋外立面、在外墙上开门窗、改变排水排烟管道等，不使用规划设计的空调外机平台而在外墙面悬挂空调室外机；
（三）擅自占用、堵塞、封闭疏散通道、安全出口、消防车通道，长期占用物业共用部位堆放物品、停放车辆；
（四）擅自占用物业共用部位、共用设施设备进行经营；
（五）擅自在业主共有绿地内铺路、取土，或者种植蔬果等；
（六）损坏业主共有绿地、园林设施、文化体育设施，在物业共用部位、共用设施设备上涂写、刻画或者擅自张贴、悬挂物品；
（七）高空抛物，任意处置固体废物或者排放超过规定标准的噪声；
（八）违反规定出租房屋、车棚车库以及进行其他违法经营活动；
（九）违反规定铺设电缆、电线为电动自行车、电动汽车充电；
（十）违反规定饲养动物；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「物业管理区域内禁止下列行为：」
-/
def check_b4d71d310d83_61 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_b4d71d310d83_61 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_b4d71d310d83_61 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_b4d71d310d83_61, and_assoc]
example : (check_b4d71d310d83_61 false false false false false false false false false false false, check_b4d71d310d83_61 false false false false false false false false false false true, check_b4d71d310d83_61 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第八十七条　违反本条例第十三条第一款、第二款规定，建设单位有下列情形之一的，由区（县、市）物业主管部门依照下列规定处理：
（一）将车位、车库出售给业主以外的单位和个人，或者违反规定出租给业主以外的单位和个人的，责令限期改正，没收违法所得；逾期未改正的，按照每违法出售、出租一个车位、车库处二万元以上五万元以下罚款；
（二）未向全体业主公布车位、车库处分情况或者公布情况不实的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款；
（三）以出售为由拒绝向业主出租车位、车库，造成车位、车库空置的，责令限期改正，并按照空置数量对每个空置的车位、车库处二万元以上五万元以下罚款。
任一情形 · 「违反本条例第十三条第一款、第二款规定，建设单位有下列情形之一的，由区（县、市）物业主管部门依照下列规定处理：」
-/
def check_b4d71d310d83_87 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_b4d71d310d83_87 (x1 x2 x3 : Bool) :
    check_b4d71d310d83_87 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_b4d71d310d83_87, and_assoc]
example : (check_b4d71d310d83_87 false false false, check_b4d71d310d83_87 false false true, check_b4d71d310d83_87 true false false) =
    (false, true, true) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第八十八条　违反本条例规定，有关单位未在规定时间内将相关资料报送备案的，依照下列规定处理：
（一）违反本条例第十五条第二款规定的，由区（县、市）人民防空主管部门责令限期补报；逾期不补报的，处一千元以上五千元以下罚款；
（二）违反本条例第四十条第一款、第六十六条第一项规定的，由区（县、市）物业主管部门责令改正；拒不改正的，可以处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b4d71d310d83_88 := inBand 100000 500000
theorem rule_b4d71d310d83_88 (fen : Nat) :
    check_b4d71d310d83_88 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b4d71d310d83_88 99999, check_b4d71d310d83_88 100000, check_b4d71d310d83_88 500000, check_b4d71d310d83_88 500001) =
    (false, true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第八十九条　违反本条例第十五条第三款规定，人民防空工程管理单位未将平时用于停车的人民防空工程向全体业主开放，出售、附赠停车位或者停车位租赁合同期限超过一年的，由区（县、市）物业主管部门责令改正，没收违法所得，可以并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b4d71d310d83_89 := inBand 5000000 20000000
theorem rule_b4d71d310d83_89 (fen : Nat) :
    check_b4d71d310d83_89 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b4d71d310d83_89 4999999, check_b4d71d310d83_89 5000000, check_b4d71d310d83_89 20000000, check_b4d71d310d83_89 20000001) =
    (false, true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第九十条　违反本条例第四十一条第一款规定，建设单位未在商品房销售（预售）现场公示前期物业服务合同、临时管理规约和物业共用部位、共用设施设备等资料的，由区（县、市）物业主管部门责令限期改正，处五千元以上一万元以下罚款；逾期未改正的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b4d71d310d83_90 := inBand 500000 1000000
theorem rule_b4d71d310d83_90 (fen : Nat) :
    check_b4d71d310d83_90 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b4d71d310d83_90 499999, check_b4d71d310d83_90 500000, check_b4d71d310d83_90 1000000, check_b4d71d310d83_90 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第九十一条　违反本条例规定，有下列情形之一的，由区（县、市）物业主管部门责令有关单位限期改正；逾期未改正的，予以通报，并处一万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款：
（一）建设单位违反本条例第四十五条规定，不移交有关档案资料的；
（二）物业服务企业违反本条例第五十六条规定，未建立、保管相关档案资料的；
（三）物业服务企业违反本条例第五十八条第五项规定，不移交有关档案资料的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b4d71d310d83_91 := inBand 1000000 5000000
theorem rule_b4d71d310d83_91 (fen : Nat) :
    check_b4d71d310d83_91 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b4d71d310d83_91 999999, check_b4d71d310d83_91 1000000, check_b4d71d310d83_91 5000000, check_b4d71d310d83_91 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第九十二条　违反本条例第五十二条第一款第七项规定，物业服务企业及其工作人员泄露、公开业主信息或者其他个人隐私的，由公安机关等部门依法处理。
违反本条例第五十二条第二款规定，物业服务企业擅自改变物业共用部位、共用设施设备用途的，依照国务院《物业管理条例》的有关规定执行；擅自利用物业共用部位、共用设施设备从事经营活动的，由区（县、市）物业主管部门责令限期改正，给予警告，并处五万元以上二十万元以下罚款；有经营所得的，收回经营所得，存入专项维修资金专用账户。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_b4d71d310d83_92 := inBand 5000000 20000000
theorem rule_b4d71d310d83_92 (fen : Nat) :
    check_b4d71d310d83_92 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_b4d71d310d83_92 4999999, check_b4d71d310d83_92 5000000, check_b4d71d310d83_92 20000000, check_b4d71d310d83_92 20000001) =
    (false, true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第九十三条　违反本条例第五十五条规定，物业服务企业未按照规定公示、更新相关信息的，由区（县、市）物业主管部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b4d71d310d83_93 := inBand 100000 500000
theorem rule_b4d71d310d83_93 (fen : Nat) :
    check_b4d71d310d83_93 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b4d71d310d83_93 99999, check_b4d71d310d83_93 100000, check_b4d71d310d83_93 500000, check_b4d71d310d83_93 500001) =
    (false, true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第九十四条　违反本条例第五十八条第一项至第四项、第五十九条规定的，由区（县、市）物业主管部门责令物业服务企业限期改正；违反规定收取物业服务费等相关资金的，责令退还；逾期未改正的，处五万元以上十万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；造成损害的，依法予以赔偿。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b4d71d310d83_94 := inBand 5000000 10000000
theorem rule_b4d71d310d83_94 (fen : Nat) :
    check_b4d71d310d83_94 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b4d71d310d83_94 4999999, check_b4d71d310d83_94 5000000, check_b4d71d310d83_94 10000000, check_b4d71d310d83_94 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文
第九十六条　违反本条例规定，物业主管部门和其他有关行政主管部门、镇（乡）人民政府、街道办事处及其工作人员未依法履行职责，有下列情形之一的，由其上级主管部门或者所在单位责令改正，并由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定划分确定物业管理区域的；
（二）未按照规定指导业主成立业主大会，进行换届选举的；
（三）未落实物业管理区域内行政主管部门执法责任清单所列职责，发现违法行为不依法查处的；
（四）截留、侵占、挪用专项维修资金的；
（五）利用职务之便，收受建设单位或者其他单位和个人的财物等不正当利益的；
（六）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「违反本条例规定，物业主管部门和其他有关行政主管部门、镇（乡）人民政府、街道办事处及其工作人员未依法履行职责，有下列情形之一的，由其上级主管部门或者所在单位责令改正，并由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b4d71d310d83_96 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b4d71d310d83_96 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b4d71d310d83_96 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b4d71d310d83_96, and_assoc]
example : (check_b4d71d310d83_96 false false false false false false, check_b4d71d310d83_96 false false false false false true, check_b4d71d310d83_96 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文
第十四条　禁止在余姚江水体实施下列行为：
（一）排放或者倾倒油类、酸液、碱液、有毒废液和放射性废弃物；
（二）排放或者倾倒工业废渣、生活垃圾、粪便和其他废弃物；
（三）清洗装贮过油类或者有毒污染物的船只、车辆和容器等；
（四）法律、法规规定的其他禁止行为。
禁止行为 · 「禁止在余姚江水体实施下列行为：」
-/
def check_9ffaadf3ac04_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9ffaadf3ac04_14 (x1 x2 x3 x4 : Bool) :
    check_9ffaadf3ac04_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9ffaadf3ac04_14, and_assoc]
example : (check_9ffaadf3ac04_14 false false false false, check_9ffaadf3ac04_14 false false false true, check_9ffaadf3ac04_14 true false false false) =
    (false, true, true) := by decide

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文
第三十一条　违反本条例第十五条第一项、第十六条第一项、第三项规定，在饮用水水源保护区内从事建设等活动的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款；并报经县级以上人民政府批准，责令拆除或者关闭。
违反本条例第十五条第二项、第四项、第十六条第二项规定，在饮用水水源保护区内从事网箱养殖或者组织进行旅游、垂钓、游艇等活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人从事种植、放养禽畜、游泳、垂钓等活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
违反本条例第十五条第三项、第十六条第四项规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以责令停产整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_9ffaadf3ac04_31 := inBand 2000000 10000000
theorem rule_9ffaadf3ac04_31 (fen : Nat) :
    check_9ffaadf3ac04_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_9ffaadf3ac04_31 1999999, check_9ffaadf3ac04_31 2000000, check_9ffaadf3ac04_31 10000000, check_9ffaadf3ac04_31 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第二十一条　用水实行计量收费制度，用户应当按照供用水合同约定缴纳水费。
公共供水单位应当为用户安装经检定合格的贸易结算水表，并定期检查和维护，保证计量准确；发生故障的，公共供水单位应当在三个工作日内予以免费更换。
禁止拆装、移动贸易结算水表或者阻碍抄表工作。
工作日数余量 · 「三个工作日内」
-/
def check_6a34b440c0dd_21 := remaining .workday 3
theorem rule_6a34b440c0dd_21 (used : Nat) :
    (∃ r : Int, check_6a34b440c0dd_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_6a34b440c0dd_21 .workday 2, check_6a34b440c0dd_21 .workday 3, check_6a34b440c0dd_21 .workday 4, check_6a34b440c0dd_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第二十九条　建设工程开工前，建设单位或者施工单位应当通过向公共供水单位或者城乡建设档案管理机构查询等方式，查明建设工程施工范围内公共供水设施的有关情况。公共供水单位或者城乡建设档案管理机构接到查询要求后，应当在三个工作日内书面告知。
建设施工可能影响公共供水设施安全的，建设单位应当征求公共供水单位的意见，制定相应的保护方案并由施工单位负责实施。
工作日数余量 · 「三个工作日内」
-/
def check_6a34b440c0dd_29 := remaining .workday 3
theorem rule_6a34b440c0dd_29 (used : Nat) :
    (∃ r : Int, check_6a34b440c0dd_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_6a34b440c0dd_29 .workday 2, check_6a34b440c0dd_29 .workday 3, check_6a34b440c0dd_29 .workday 4, check_6a34b440c0dd_29 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第三十二条　定额用水指标实行动态调整制度。
调整定额用水指标的条件、程序等具体办法，由市水行政主管部门另行制定。有下列情形之一的，不得增加定额用水指标：
（一）用水单耗、重复利用率等主要用水指标未达到行业标准的；
（二）对内部管网漏损未及时采取有效措施的；
（三）使用国家明令淘汰的用水工艺、设备和器具的；
（四）未按照规定开展水平衡测试工作的；
（五）未按照规定缴纳超定额累进加价水费的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，不得增加定额用水指标：」
-/
def check_6a34b440c0dd_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_6a34b440c0dd_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6a34b440c0dd_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_6a34b440c0dd_32, and_assoc]
example : (check_6a34b440c0dd_32 false false false false false false, check_6a34b440c0dd_32 false false false false false true, check_6a34b440c0dd_32 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第四十四条　公共供水单位有下列行为之一的，由供水主管部门责令限期改正，处五千元以上三万元以下罚款：
（一）违反本条例第十七条第一款、第十八条第一款规定，供水水质、水压不符合国家规定标准的；
（二）违反本条例第二十条第一款、第二款规定，擅自停止供水或者未履行停水通知义务的；
（三）违反本条例第二十条第三款规定，未在规定时间内采取应急供水措施的；
（四）违反本条例第二十一条第二款规定，未安装或者更换贸易结算水表的；
（五）违反本条例第二十四条第二款规定，未制定突发事件应急预案的；
（六）违反本条例第二十五条第一款规定，未定期检查维修供水设施或者在供水设施发生故障后未及时组织抢修的。
有前款第一项、第二项、第六项规定行为之一，情节严重的，报经市、区（县、市）人民政府批准，可以责令停业整顿。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_6a34b440c0dd_44 := inBand 500000 3000000
theorem rule_6a34b440c0dd_44 (fen : Nat) :
    check_6a34b440c0dd_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_6a34b440c0dd_44 499999, check_6a34b440c0dd_44 500000, check_6a34b440c0dd_44 3000000, check_6a34b440c0dd_44 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第四十五条　单位或者个人有下列行为之一的，由供水主管部门责令限期改正，处二千元以上二万元以下罚款：
（一）违反本条例第十八条第二款规定，在公共供水设施上直接装泵抽水或者安装其他设施影响正常供水的；
（二）违反本条例第二十一条第三款规定，拆装、移动贸易结算水表的；
（三）违反本条例第二十二条规定，盗用、转供公共供水或者擅自改变用水性质的；
（四）违反本条例第二十七条第一款规定，擅自改装、拆除或者迁移公共供水设施的；
（五）违反本条例第二十八条第三款规定，在安全保护范围内，从事挖坑取土或者修建建筑物、构筑物等危害供水设施安全活动的；
（六）违反本条例第三十条第一款规定，擅自将自建供水设施管网系统与公共供水管网系统连接的。
有前款第三项规定行为的，还应当按照实际的用水性质和用水量补交水费。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_6a34b440c0dd_45 := inBand 200000 2000000
theorem rule_6a34b440c0dd_45 (fen : Nat) :
    check_6a34b440c0dd_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_6a34b440c0dd_45 199999, check_6a34b440c0dd_45 200000, check_6a34b440c0dd_45 2000000, check_6a34b440c0dd_45 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第四十六条　违反本条例第三十条第二款规定，产生或者使用有毒、有害物质的单位将其生产用水管网系统与公共供水管网系统直接连接的，由供水主管部门责令立即拆除，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_6a34b440c0dd_46 := inBand 10000000 50000000
theorem rule_6a34b440c0dd_46 (fen : Nat) :
    check_6a34b440c0dd_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_6a34b440c0dd_46 9999999, check_6a34b440c0dd_46 10000000, check_6a34b440c0dd_46 50000000, check_6a34b440c0dd_46 50000001) =
    (false, true, true, false) := by decide

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文
第四十七条　违反本条例第三十六条第二款规定，重点监控用水单位未开展水平衡测试的，由区（县、市）城镇供水主管部门、水行政主管部门按照各自职责责令限期改正，处五万元以上三十万元以下罚款。
罚款区间 · 「五万元以上三十万元以下罚款」
-/
def check_6a34b440c0dd_47 := inBand 5000000 30000000
theorem rule_6a34b440c0dd_47 (fen : Nat) :
    check_6a34b440c0dd_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 25000000 :=
  offset_iff 5000000 30000000 fen (by decide)
example : (check_6a34b440c0dd_47 4999999, check_6a34b440c0dd_47 5000000, check_6a34b440c0dd_47 30000000, check_6a34b440c0dd_47 30000001) =
    (false, true, true, false) := by decide

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文
第四十条　违反本条例第三十三条规定的，由公安机关责令改正，予以警告，并可处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_ee8ab006d478_40 := inBand 100000 500000
theorem rule_ee8ab006d478_40 (fen : Nat) :
    check_ee8ab006d478_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ee8ab006d478_40 99999, check_ee8ab006d478_40 100000, check_ee8ab006d478_40 500000, check_ee8ab006d478_40 500001) =
    (false, true, true, false) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第二十三条　从事公共停车场经营应当办理工商和税务登记手续，并在领取营业执照之日起十五日内报城市管理部门备案。
日数余量 · 「十五日内」
-/
def check_26dac7a75827_23 := remaining .day 15
theorem rule_26dac7a75827_23 (used : Nat) :
    (∃ r : Int, check_26dac7a75827_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_26dac7a75827_23 .day 14, check_26dac7a75827_23 .day 15, check_26dac7a75827_23 .day 16, check_26dac7a75827_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第四十二条　公共停车场经营者有违反本条例第二十八条规定的行为的，由城市管理部门责令限期改正，逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_26dac7a75827_42 := inBand 50000 500000
theorem rule_26dac7a75827_42 (fen : Nat) :
    check_26dac7a75827_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_26dac7a75827_42 49999, check_26dac7a75827_42 50000, check_26dac7a75827_42 500000, check_26dac7a75827_42 500001) =
    (false, true, true, false) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第四十四条　违反本条例第三十三条第一款规定，违法设置、毁损、撤除道路停车泊位和标志标线，妨碍道路停车泊位的停车功能或者将道路停车泊位据为专用的，由公安机关交通管理部门责令限期改正，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_26dac7a75827_44 := inBand 50000 500000
theorem rule_26dac7a75827_44 (fen : Nat) :
    check_26dac7a75827_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_26dac7a75827_44 49999, check_26dac7a75827_44 50000, check_26dac7a75827_44 500000, check_26dac7a75827_44 500001) =
    (false, true, true, false) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文
第四十五条　违反本条例第三十七条规定，在道路停车泊位不按规定时间、准停车型停放车辆或者使用收费道路停车泊位不缴费的，由城市管理部门责令改正，可以处五十元以上一百五十元以下罚款。
罚款区间 · 「五十元以上一百五十元以下罚款」
-/
def check_26dac7a75827_45 := inBand 5000 15000
theorem rule_26dac7a75827_45 (fen : Nat) :
    check_26dac7a75827_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 10000 :=
  offset_iff 5000 15000 fen (by decide)
example : (check_26dac7a75827_45 4999, check_26dac7a75827_45 5000, check_26dac7a75827_45 15000, check_26dac7a75827_45 15001) =
    (false, true, true, false) := by decide

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文
第二十九条　公民在参加健身活动时应当遵守公共秩序和全民健身设施管理维护责任单位制定的管理制度，文明健身，不得有下列行为：
（一）损毁、破坏全民健身设施；
（二）从事封建迷信、色情、暴力、赌博等活动；
（三）违反噪声污染防治、道路交通安全等法律、法规的规定，影响其他公民正常工作、学习、生活；
（四）其他扰乱公共秩序、妨害社会管理的行为。
禁止行为 · 「公民在参加健身活动时应当遵守公共秩序和全民健身设施管理维护责任单位制定的管理制度，文明健身，不得有下列行为：」
-/
def check_9278970dc434_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9278970dc434_29 (x1 x2 x3 x4 : Bool) :
    check_9278970dc434_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9278970dc434_29, and_assoc]
example : (check_9278970dc434_29 false false false false, check_9278970dc434_29 false false false true, check_9278970dc434_29 true false false false) =
    (false, true, true) := by decide

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文
第四十七条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_9278970dc434_47 := reached 20211001
theorem rule_9278970dc434_47 (d : Nat) (h : check_9278970dc434_47 d) (later : Nat) (le : d ≤ later) :
    check_9278970dc434_47 later := reached_later h le
example : ¬ check_9278970dc434_47 20210930 ∧ check_9278970dc434_47 20211001 := by
  unfold check_9278970dc434_47 reached
  decide

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文
第三十八条　本条例自2020年4月1日起施行。
施行日 · 「本条例自2020年4月1日起施行。」
-/
def check_5d7c07634606_38 := reached 20200401
theorem rule_5d7c07634606_38 (d : Nat) (h : check_5d7c07634606_38 d) (later : Nat) (le : d ≤ later) :
    check_5d7c07634606_38 later := reached_later h le
example : ¬ check_5d7c07634606_38 20200331 ∧ check_5d7c07634606_38 20200401 := by
  unfold check_5d7c07634606_38 reached
  decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第十六条　公共汽车客运管理机构应当与取得线路经营权的经营者签订公共汽车客运线路经营合同。线路经营合同的内容应当包括运营线路、站点、班次及其间隔时间、车辆数、车型、车辆载客限额、票价、经营服务质量标准、经营评估和考核、经营期限、违约责任等应当由经营者履行的义务和主管部门履行的职责。
线路经营权每期不得超过十年。经营者如需延续经营期限的，应当在经营期限届满六个月前向公共汽车客运管理机构申请延续经营期限。经营者运营服务质量达到规定要求的，公共汽车客运管理机构应当在收到申请后三十日内予以批准。符合下列情形之一的，原线路经营权终止，公共汽车客运管理机构应当对线路经营权重新授予或者进行调整:
（一）线路经营权未获延期的；
（二）经营者未按期申请或者不申请延续经营的；
（三）线路经营权被撤销的。
经营者在线路经营合同有效期限内提出解除合同的，应当提前提出书面申请，公共汽车客运管理机构应当自收到申请后三个月内作出书面答复，逾期未作出书面答复的视为同意解除合同；在公共汽车客运管理机构同意前，经营者应当继续履行合同。
公共汽车客运管理机构应当按照线路经营合同规定的经营车辆数量发放公共汽车营运证。经营者不得涂改、伪造、转让、出借公共汽车营运证。
日数余量 · 「三十日内」
-/
def check_0c395085d9ab_16 := remaining .day 30
theorem rule_0c395085d9ab_16 (used : Nat) :
    (∃ r : Int, check_0c395085d9ab_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c395085d9ab_16 .day 29, check_0c395085d9ab_16 .day 30, check_0c395085d9ab_16 .day 31, check_0c395085d9ab_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第三十七条　违反本条例规定，有下列行为之一的，由公共汽车客运管理机构责令停止违法行为，没收违法所得，并可处两万元以上五万元以下罚款:
（一）未取得线路运营权，擅自从事公共汽车客运业务的；
（二）擅自处分线路经营权的；
（三）擅自停业、停运的。
罚款区间 · 「两万元以上五万元以下罚款」
-/
def check_0c395085d9ab_37 := inBand 2000000 5000000
theorem rule_0c395085d9ab_37 (fen : Nat) :
    check_0c395085d9ab_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0c395085d9ab_37 1999999, check_0c395085d9ab_37 2000000, check_0c395085d9ab_37 5000000, check_0c395085d9ab_37 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第三十八条　违反本条例规定，有下列行为之一的，由公共汽车客运管理机构责令停止违法行为、恢复原状，没收违法所得，并可处一万元以上五万元以下罚款:
（一）经营者擅自将场站设施关闭或者移作他用的；
（二）擅自迁移、拆除、占用公共汽车场站设施的；
（三）涂改、伪造、转让、出借公共汽车营运证的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0c395085d9ab_38 := inBand 1000000 5000000
theorem rule_0c395085d9ab_38 (fen : Nat) :
    check_0c395085d9ab_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0c395085d9ab_38 999999, check_0c395085d9ab_38 1000000, check_0c395085d9ab_38 5000000, check_0c395085d9ab_38 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第三十九条　违反本条例规定，经营者有下列行为之一的，由公共汽车客运管理机构责令其停止违法行为，可处三百元以上三千元以下罚款:
（一）不按照公共汽车客运管理机构的要求和统一调度实施运营调整、组织疏运的；
（二）未按核准的线路、站点、班次、时间组织运营的；
（三）运营车辆不符合本条例第二十三条第（二）项至第（五）项规定的。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_0c395085d9ab_39 := inBand 30000 300000
theorem rule_0c395085d9ab_39 (fen : Nat) :
    check_0c395085d9ab_39 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_0c395085d9ab_39 29999, check_0c395085d9ab_39 30000, check_0c395085d9ab_39 300000, check_0c395085d9ab_39 300001) =
    (false, true, true, false) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第四十条　驾驶员、乘务员违反本条例第二十六条规定的，由公共汽车客运管理机构责令改正，拒不改正的，可处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_0c395085d9ab_40 := inBand 5000 50000
theorem rule_0c395085d9ab_40 (fen : Nat) :
    check_0c395085d9ab_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_0c395085d9ab_40 4999, check_0c395085d9ab_40 5000, check_0c395085d9ab_40 50000, check_0c395085d9ab_40 50001) =
    (false, true, true, false) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第四十一条　违反本条例规定，有下列行为之一的，由公共汽车客运管理机构责令停止违法行为，排除妨碍，并处五百元以上三千元以下罚款，造成公共汽车或场站设施财产损失的，应当由责任人赔付:
（一）损坏或者污损公共汽车、场站设施的；
（二）在公共汽车首末站、枢纽站、停车场内擅自停放车辆、堆放物品的。
有关单位和个人在公共汽车途经站内擅自停放车辆、堆放物品，或者擅自在公共汽车专用道内行驶、停放车辆的，由市政设施主管部门、公路管理机构、公安机关交通管理部门依照相关法律、法规的规定处理。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_0c395085d9ab_41 := inBand 50000 300000
theorem rule_0c395085d9ab_41 (fen : Nat) :
    check_0c395085d9ab_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_0c395085d9ab_41 49999, check_0c395085d9ab_41 50000, check_0c395085d9ab_41 300000, check_0c395085d9ab_41 300001) =
    (false, true, true, false) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文
第四十三条　违反本条例规定，公共汽车场站设施管理单位未做好场站维护管理，由公共汽车客运管理机构责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_0c395085d9ab_43 := inBand 100000 500000
theorem rule_0c395085d9ab_43 (fen : Nat) :
    check_0c395085d9ab_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_0c395085d9ab_43 99999, check_0c395085d9ab_43 100000, check_0c395085d9ab_43 500000, check_0c395085d9ab_43 500001) =
    (false, true, true, false) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文
第七条　辅警不得有下列行为：
（一）泄露工作秘密；
（二）非法剥夺、限制他人人身自由，体罚、虐待、殴打、侮辱违法犯罪嫌疑人或者其他人员；
（三）利用职务之便为自己或者他人谋取私利；
（四）占用、损毁涉案财物；
（五）越权使用公安数字证书，非法获取、买卖、泄露其他组织和个人信息；
（六）其他违纪违法行为。
禁止行为 · 「辅警不得有下列行为：」
-/
def check_8a100655474b_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8a100655474b_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8a100655474b_7 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8a100655474b_7, and_assoc]
example : (check_8a100655474b_7 false false false false false false, check_8a100655474b_7 false false false false false true, check_8a100655474b_7 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文
第十二条　有下列情形之一的人员，不得招聘为辅警：
（一）曾被开除党籍、军籍的；
（二）受过刑事处罚或者涉嫌犯罪尚未结案的；
（三）曾被行政拘留、司法拘留或者曾因吸毒、卖淫嫖娼、赌博等行为受过行政处罚的；
（四）曾被国家机关、事业单位开除公职或者辞退的；
（五）曾因违反辅警管理相关规定被解除劳动合同的；
（六）有严重个人不良信用记录的；
（七）其他不适宜从事警务辅助工作的。
任一情形 · 「有下列情形之一的人员，不得招聘为辅警：」
-/
def check_8a100655474b_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8a100655474b_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8a100655474b_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8a100655474b_12, and_assoc]
example : (check_8a100655474b_12 false false false false false false false, check_8a100655474b_12 false false false false false false true, check_8a100655474b_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文
第十七条　辅警有下列情形之一的，公安机关可以依法解除劳动合同：
（一）在试用期间被证明不符合录用条件的；
（二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（三）严重违反公安机关纪律要求或者规章制度的；
（四）严重失职，营私舞弊，对公安机关造成重大损害或者不良影响的；
（五）被依法追究刑事责任的；
（六）法律、行政法规规定可以解除劳动合同的其他情形。
任一情形 · 「辅警有下列情形之一的，公安机关可以依法解除劳动合同：」
-/
def check_8a100655474b_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8a100655474b_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8a100655474b_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8a100655474b_17, and_assoc]
example : (check_8a100655474b_17 false false false false false false, check_8a100655474b_17 false false false false false true, check_8a100655474b_17 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文
第二十六条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_8a100655474b_26 := reached 20210101
theorem rule_8a100655474b_26 (d : Nat) (h : check_8a100655474b_26 d) (later : Nat) (le : d ≤ later) :
    check_8a100655474b_26 later := reached_later h le
example : ¬ check_8a100655474b_26 20201231 ∧ check_8a100655474b_26 20210101 := by
  unfold check_8a100655474b_26 reached
  decide

/- 《宁波市公筷使用规定》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250
原文
第九条　本规定自2022年10月1日起施行。
施行日 · 「本规定自2022年10月1日起施行。」
-/
def check_f59c03f3795c_9 := reached 20221001
theorem rule_f59c03f3795c_9 (d : Nat) (h : check_f59c03f3795c_9 d) (later : Nat) (le : d ≤ later) :
    check_f59c03f3795c_9 later := reached_later h le
example : ¬ check_f59c03f3795c_9 20220930 ∧ check_f59c03f3795c_9 20221001 := by
  unfold check_f59c03f3795c_9 reached
  decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第四十三条　违反本条例第十三条第一款规定，未按照规定办理犬只准养登记的，由公安机关责令限期改正，对个人养犬的，可以处三百元以上一千元以下罚款；对单位养犬的，可以处一千元以上三千元以下罚款。逾期不改正的，没收犬只。
违反本条例第十三条第三款规定，在重点管理区内饲养禁养犬只的，由公安机关责令改正，处二千元以上五千元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「三百元以上一千元以下罚款」
-/
def check_7b35da58f37a_43 := inBand 30000 100000
theorem rule_7b35da58f37a_43 (fen : Nat) :
    check_7b35da58f37a_43 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (check_7b35da58f37a_43 29999, check_7b35da58f37a_43 30000, check_7b35da58f37a_43 100000, check_7b35da58f37a_43 100001) =
    (false, true, true, false) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第四十四条　违反本条例第十四条规定，养犬超过限养数量的，由公安机关责令改正，每超养一只处五百元以上一千元以下罚款；拒不改正的，没收其超过限养数量的犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_7b35da58f37a_44 := inBand 50000 100000
theorem rule_7b35da58f37a_44 (fen : Nat) :
    check_7b35da58f37a_44 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7b35da58f37a_44 49999, check_7b35da58f37a_44 50000, check_7b35da58f37a_44 100000, check_7b35da58f37a_44 100001) =
    (false, true, true, false) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第四十五条　违反本条例第十五条第一款规定，个人接收寄养犬只超过规定数量或者期限的，由公安机关责令送养人和接收人限期改正，分别处二百元以上五百元以下罚款;逾期不改正的，没收犬只，并吊销养犬登记证。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_7b35da58f37a_45 := inBand 20000 50000
theorem rule_7b35da58f37a_45 (fen : Nat) :
    check_7b35da58f37a_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_7b35da58f37a_45 19999, check_7b35da58f37a_45 20000, check_7b35da58f37a_45 50000, check_7b35da58f37a_45 50001) =
    (false, true, true, false) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第四十六条　违反本条例第十九条规定，逾期不办理养犬变更登记或者注销登记的，由公安机关责令改正，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7b35da58f37a_46 := inBand 5000 20000
theorem rule_7b35da58f37a_46 (fen : Nat) :
    check_7b35da58f37a_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7b35da58f37a_46 4999, check_7b35da58f37a_46 5000, check_7b35da58f37a_46 20000, check_7b35da58f37a_46 20001) =
    (false, true, true, false) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第四十七条　违反本条例第二十一条第一项规定，未为犬只佩戴有效犬牌的，由综合行政执法部门责令改正，处二十元以上二百元以下罚款；未为犬只佩戴有效免疫牌的，由农业农村部门责令改正，处二十元以上二百元以下罚款。
违反本条例第二十一条第二项规定的，由公安机关责令改正，处二百元以上五百元以下罚款；情节严重的，没收犬只，并处五百元以上二千元以下罚款。
违反本条例第二十一条第四项、第三十三条第一款规定，犬吠扰民的，由公安机关处警告；警告后不改正的，处二百元以上五百元以下罚款。
养犬人违反本条例第二十一条第五项规定，遗弃、虐待犬只的，由公安机关没收犬只，处五百元以上二千元以下罚款。
违反本条例第二十一条第六项规定，放任犬只伤害他人的，由公安机关处二千元以上五千元以下罚款;情节严重的，没收犬只，并处五千元以上一万元以下罚款。造成他人损害的，依法承担赔偿责任。
公安机关依照本条规定没收准养犬只的，并处吊销养犬登记证。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_7b35da58f37a_47 := inBand 200000 500000
theorem rule_7b35da58f37a_47 (fen : Nat) :
    check_7b35da58f37a_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_7b35da58f37a_47 199999, check_7b35da58f37a_47 200000, check_7b35da58f37a_47 500000, check_7b35da58f37a_47 500001) =
    (false, true, true, false) := by decide

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文
第四十八条　违反本条例第二十二条第一款第一项至第三项规定，未以犬链有效管控犬只、犬链超过规定长度、未为大型犬佩戴嘴套、未主动避让他人，或者养犬人将犬只交由非完全民事行为能力人出户的，由综合行政执法部门责令改正，处二十元以上二百元以下罚款；情节严重的，处二百元以上二千元以下罚款，并可以没收犬只，由公安机关注销养犬登记证。
违反本条例第二十二条第二款规定的，由公安机关责令改正，处五十元以上五百元以下罚款；情节严重的，没收犬只，并处五百元以上五千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_7b35da58f37a_48 := inBand 2000 20000
theorem rule_7b35da58f37a_48 (fen : Nat) :
    check_7b35da58f37a_48 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_7b35da58f37a_48 1999, check_7b35da58f37a_48 2000, check_7b35da58f37a_48 20000, check_7b35da58f37a_48 20001) =
    (false, true, true, false) := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文
第十五条　回收生产性废旧金属的再生资源回收企业和回收非生产性废旧金属的再生资源回收经营者，应当按照国家规定，在领取营业执照后十五日内，向所在地公安机关办理备案。
日数余量 · 「十五日内」
-/
def check_d560f8826a40_15 := remaining .day 15
theorem rule_d560f8826a40_15 (used : Nat) :
    (∃ r : Int, check_d560f8826a40_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d560f8826a40_15 .day 14, check_d560f8826a40_15 .day 15, check_d560f8826a40_15 .day 16, check_d560f8826a40_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文
第三十八条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_d560f8826a40_38 := reached 20220701
theorem rule_d560f8826a40_38 (d : Nat) (h : check_d560f8826a40_38 d) (later : Nat) (le : d ≤ later) :
    check_d560f8826a40_38 later := reached_later h le
example : ¬ check_d560f8826a40_38 20220630 ∧ check_d560f8826a40_38 20220701 := by
  unfold check_d560f8826a40_38 reached
  decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文
第二十五条　驾驶拖拉机、联合收割机，驾驶人应当依法取得驾驶证。
申请拖拉机、联合收割机驾驶证的，申请人应当符合国家规定的驾驶许可条件，经考试合格的，农业机械管理部门应当在二个工作日内核发驾驶证。
工作日数余量 · 「二个工作日内」
-/
def check_4c123555cc00_25 := remaining .workday 2
theorem rule_4c123555cc00_25 (used : Nat) :
    (∃ r : Int, check_4c123555cc00_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_4c123555cc00_25 .workday 1, check_4c123555cc00_25 .workday 2, check_4c123555cc00_25 .workday 3, check_4c123555cc00_25 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文
第二十九条　违反本条例第二十一条规定，使用未办理登记的拖拉机、联合收割机的，责令改正；拒不改正的，处一百元以上五百元以下罚款；情节严重的，依法吊销有关人员的驾驶证。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4c123555cc00_29 := inBand 10000 50000
theorem rule_4c123555cc00_29 (fen : Nat) :
    check_4c123555cc00_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4c123555cc00_29 9999, check_4c123555cc00_29 10000, check_4c123555cc00_29 50000, check_4c123555cc00_29 50001) =
    (false, true, true, false) := by decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文
第三十条　违反本条例第二十五条规定，未取得驾驶证驾驶拖拉机、联合收割机的，责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4c123555cc00_30 := inBand 10000 50000
theorem rule_4c123555cc00_30 (fen : Nat) :
    check_4c123555cc00_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4c123555cc00_30 9999, check_4c123555cc00_30 10000, check_4c123555cc00_30 50000, check_4c123555cc00_30 50001) =
    (false, true, true, false) := by decide

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文
第三十一条　违反本条例第二十七条规定，使用拼装的或者已达到国家报废条件的拖拉机、联合收割机的，予以回收，依法报废，对驾驶人处一百元以上五百元以下罚款；情节严重的，依法吊销拖拉机、联合收割机驾驶证。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_4c123555cc00_31 := inBand 10000 50000
theorem rule_4c123555cc00_31 (fen : Nat) :
    check_4c123555cc00_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_4c123555cc00_31 9999, check_4c123555cc00_31 10000, check_4c123555cc00_31 50000, check_4c123555cc00_31 50001) =
    (false, true, true, false) := by decide

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文
第三十五条　违反本条例第二十六条规定，在林区野外用火或携带火种上山不听劝阻的，由县级以上林业行政主管部门责令停止违法行为，给予警告，并处二百元以上三千元以下的罚款；违反规定在林区用火引起山火，达到荒火或森林火警程度的，责令改正，给予警告，并处五百元以上三千元以下的罚款；烧毁森林面积达到森林火灾程度的，责令限期补种树木，赔偿经济损失，并处一千元以上三千元以下的罚款。
罚款区间 · 「二百元以上三千元以下的罚款」
-/
def check_c6b6ef9adba5_35 := inBand 20000 300000
theorem rule_c6b6ef9adba5_35 (fen : Nat) :
    check_c6b6ef9adba5_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_c6b6ef9adba5_35 19999, check_c6b6ef9adba5_35 20000, check_c6b6ef9adba5_35 300000, check_c6b6ef9adba5_35 300001) =
    (false, true, true, false) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第三十四条　有关部门在执法过程中需要对出租房安全管理要求予以认定的，住房和城乡建设、自然资源和规划等部门应当在三个工作日内予以认定；因涉及房屋安全鉴定等情形需要延期的，应当说明理由。
出租房安全隐患需要多部门联合处置的，可以组织开展联合执法。联合执法事项清单和执法牵头部门由公安机关会同消防救援、住房和城乡建设、应急管理等部门另行制定、明确。
有关部门应当将涉及安全隐患较大、情节较为严重等具有一定社会影响的出租房安全管理行政处罚决定，依法公开。
工作日数余量 · 「三个工作日内」
-/
def check_51ede8742c23_34 := remaining .workday 3
theorem rule_51ede8742c23_34 (used : Nat) :
    (∃ r : Int, check_51ede8742c23_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_51ede8742c23_34 .workday 2, check_51ede8742c23_34 .workday 3, check_51ede8742c23_34 .workday 4, check_51ede8742c23_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第三十八条　镇（乡）人民政府、街道办事处、村（居）民委员会可以通过设立出租房一站式服务平台等方式，联合公安、消防救援、住房和城乡建设、应急管理等部门，为出租人、承租人提供消防指导、装修指导、代为报送登记备案信息等服务。
出租人、承租人就出租房是否符合建筑、消防等安全要求等事项，咨询镇（乡）人民政府、街道办事处或者区（县、市）住房和城乡建设、消防救援等部门的，有关部门应当在十个工作日内予以答复。
工作日数余量 · 「十个工作日内」
-/
def check_51ede8742c23_38 := remaining .workday 10
theorem rule_51ede8742c23_38 (used : Nat) :
    (∃ r : Int, check_51ede8742c23_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_51ede8742c23_38 .workday 9, check_51ede8742c23_38 .workday 10, check_51ede8742c23_38 .workday 11, check_51ede8742c23_38 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第四十一条　违反本条例第十三条第一款第一项、第二项规定的，由消防救援机构责令限期改正；逾期不改正，出租人是单位的，对单位处三千元以上三万元以下罚款，出租人是个人的，对个人处五百元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_51ede8742c23_41 := inBand 300000 3000000
theorem rule_51ede8742c23_41 (fen : Nat) :
    check_51ede8742c23_41 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_51ede8742c23_41 299999, check_51ede8742c23_41 300000, check_51ede8742c23_41 3000000, check_51ede8742c23_41 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第四十四条　违反本条例规定，公安、消防救援、住房和城乡建设、应急管理等部门和镇（乡）人民政府、街道办事处及其工作人员，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反规定收取费用的；
（二）将出租房安全管理工作中获悉的信息用于法定职责以外用途的；
（三）不按照要求在基层智治系统中录入、更新出租房管理信息的；
（四）不履行或者怠于履行出租房安全管理监督检查职责的；
（五）发现安全隐患不及时通知有关单位或者个人整改的；
（六）未按照规定采取应急处置措施的；
（七）违法实施行政处罚的；
（八）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「违反本条例规定，公安、消防救援、住房和城乡建设、应急管理等部门和镇（乡）人民政府、街道办事处及其工作人员，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_51ede8742c23_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_51ede8742c23_44 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_51ede8742c23_44 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_51ede8742c23_44, and_assoc]
example : (check_51ede8742c23_44 false false false false false false false false, check_51ede8742c23_44 false false false false false false false true, check_51ede8742c23_44 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文
第四十七条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_51ede8742c23_47 := reached 20240301
theorem rule_51ede8742c23_47 (d : Nat) (h : check_51ede8742c23_47 d) (later : Nat) (le : d ≤ later) :
    check_51ede8742c23_47 later := reached_later h le
example : ¬ check_51ede8742c23_47 20240229 ∧ check_51ede8742c23_47 20240301 := by
  unfold check_51ede8742c23_47 reached
  decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第十八条　出租汽车经营者不得有下列行为：
（一）以卖断、长期出租出租汽车营运权等方式，变相转让出租汽车营运权；
（二）违反出租汽车营运权使用合同约定，通过收取或变相收取违反标准的风险保证金等方式转嫁经营风险；
（三）由驾驶员出资购置营运车辆；
（四）取得出租汽车营运权后六个月内无正当理由不投入营运，或者无正当理由在经营期限内连续六个月不营运。
禁止行为 · 「出租汽车经营者不得有下列行为：」
-/
def check_3235b669d0ec_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3235b669d0ec_18 (x1 x2 x3 x4 : Bool) :
    check_3235b669d0ec_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3235b669d0ec_18, and_assoc]
example : (check_3235b669d0ec_18 false false false false, check_3235b669d0ec_18 false false false true, check_3235b669d0ec_18 true false false false) =
    (false, true, true) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第二十三条　出租汽车驾驶员不得拒绝载客、不得在载客营运途中无正当理由终止服务。出租汽车显示空车时，有下列情形之一的，属于拒绝载客的行为：
（一）遇乘客招呼停车后，不载客的；
（二）在公共场所候客时拒绝载客的；
（三）主动招揽乘客后，拒绝载客的；
（四）在核定经营区域内，以自定营运目的地等方式挑选乘客的。
任一情形 · 「出租汽车显示空车时，有下列情形之一的，属于拒绝载客的行为：」
-/
def check_3235b669d0ec_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3235b669d0ec_23 (x1 x2 x3 x4 : Bool) :
    check_3235b669d0ec_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3235b669d0ec_23, and_assoc]
example : (check_3235b669d0ec_23 false false false false, check_3235b669d0ec_23 false false false true, check_3235b669d0ec_23 true false false false) =
    (false, true, true) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第二十七条　乘客应当按规定的收费标准支付车费。有下列情形之一的，可以拒付车费：
（一）租乘的出租汽车无计价器或者有计价器不使用的；
（二）驾驶员不出具有效的本车次出租汽车专用发票的；
（三）租乘的出租汽车在起步费里程内发生故障，无法完成运送任务的；
（四）未经同意拼载其他乘客的。
任一情形 · 「有下列情形之一的，可以拒付车费：」
-/
def check_3235b669d0ec_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3235b669d0ec_27 (x1 x2 x3 x4 : Bool) :
    check_3235b669d0ec_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3235b669d0ec_27, and_assoc]
example : (check_3235b669d0ec_27 false false false false, check_3235b669d0ec_27 false false false true, check_3235b669d0ec_27 true false false false) =
    (false, true, true) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第三十六条　交通运输主管部门应当组织出租汽车行业开展优质服务、文明创建活动，并会同有关部门和新闻媒体宣传先进典型。
出租汽车经营者和驾驶员有下列情形之一且事迹突出的，市和县（市）区人民政府或者交通运输主管部门、出租汽车管理机构应当给予表彰或者奖励：
（一）积极参与优质服务、文明创建和社会公益活动；
（二）积极参加抢险救灾等活动；
（三）有拾金不昧、见义勇为、救死扶伤等行为；
（四）维护公共利益、社会稳定。
任一情形 · 「出租汽车经营者和驾驶员有下列情形之一且事迹突出的，市和县（市）区人民政府或者交通运输主管部门、出租汽车管理机构应当给予表彰或者奖励：」
-/
def check_3235b669d0ec_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3235b669d0ec_36 (x1 x2 x3 x4 : Bool) :
    check_3235b669d0ec_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3235b669d0ec_36, and_assoc]
example : (check_3235b669d0ec_36 false false false false, check_3235b669d0ec_36 false false false true, check_3235b669d0ec_36 true false false false) =
    (false, true, true) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第三十八条　违反本条例规定，有下列情形之一的，由出租汽车管理机构责令停止经营，没收违法所得，并处一万元以上五万元以下的罚款：
（一）未取得经营许可证、营运权证，从事出租汽车经营的；
（二）使用伪造、涂改或者无效的经营许可证、营运权证，从事出租汽车经营的；
（三）出租汽车营运权期限届满后，未取得出租汽车营运权从事营运的；
（四）擅自使用出租汽车专用标志标识的。
任一情形 · 「违反本条例规定，有下列情形之一的，由出租汽车管理机构责令停止经营，没收违法所得，并处一万元以上五万元以下的罚款：」
-/
def check_3235b669d0ec_38 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3235b669d0ec_38 (x1 x2 x3 x4 : Bool) :
    check_3235b669d0ec_38 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3235b669d0ec_38, and_assoc]
example : (check_3235b669d0ec_38 false false false false, check_3235b669d0ec_38 false false false true, check_3235b669d0ec_38 true false false false) =
    (false, true, true) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第三十九条　违反本条例规定，出租汽车经营者有下列情形之一的，由出租汽车管理机构吊销营运权证：
（一）违反本条例第十八条规定的；
（二）营运车辆服务质量考评连续两年不合格的。
任一情形 · 「违反本条例规定，出租汽车经营者有下列情形之一的，由出租汽车管理机构吊销营运权证：」
-/
def check_3235b669d0ec_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3235b669d0ec_39 (x1 x2 : Bool) :
    check_3235b669d0ec_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3235b669d0ec_39]
example : (check_3235b669d0ec_39 false false, check_3235b669d0ec_39 false true, check_3235b669d0ec_39 true false) =
    (false, true, true) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第四十条　违反本条例规定，出租汽车经营者有下列情形之一的，由出租汽车管理机构责令其限期整改，处一千元以上五千元以下罚款；逾期未整改或者经整改仍达不到要求的，吊销经营许可证：
（一）不再具备本条例规定的许可条件的；
（二）存在重大安全隐患或者发生较大安全责任事故的；
（三）发生交通事故、自然灾害或者其他突发应急事件，不服从县级以上人民政府或者交通运输、公安等有关部门统一调度、指挥的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3235b669d0ec_40 := inBand 100000 500000
theorem rule_3235b669d0ec_40 (fen : Nat) :
    check_3235b669d0ec_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3235b669d0ec_40 99999, check_3235b669d0ec_40 100000, check_3235b669d0ec_40 500000, check_3235b669d0ec_40 500001) =
    (false, true, true, false) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第四十一条　违反本条例规定，出租汽车经营者有下列情形之一的，由出租汽车管理机构责令其改正，可以按以下规定处罚：
（一）服务监督卡所记载的车辆牌号与驾驶员所驾出租汽车车辆牌号不相符的，处五十元罚款；
（二）将出租汽车交与无服务监督卡的人员驾驶的，处二百元罚款；
（三）对退出营运的车辆，未及时拆除计价器、顶灯等出租汽车专用装置、清除出租汽车专用标志标识或者颜色的，处一千元罚款；
（四）超过限定标准收取承包费的，处五千元罚款；
（五）出租汽车未按规定更新继续从事营运的，责令停止营运，并处五千元罚款。
任一情形 · 「违反本条例规定，出租汽车经营者有下列情形之一的，由出租汽车管理机构责令其改正，可以按以下规定处罚：」
-/
def check_3235b669d0ec_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3235b669d0ec_41 (x1 x2 x3 x4 x5 : Bool) :
    check_3235b669d0ec_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3235b669d0ec_41, and_assoc]
example : (check_3235b669d0ec_41 false false false false false, check_3235b669d0ec_41 false false false false true, check_3235b669d0ec_41 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第四十二条　出租汽车驾驶员违反本条例第十五条、第二十二条、第二十三条规定的，由出租汽车管理机构责令其改正，处三百元以上三千元以下罚款，可以并处暂扣三十日以下的车辆营运权证、从业资格证；情节严重的，由原许可单位吊销车辆营运权证、从业资格证。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_3235b669d0ec_42 := inBand 30000 300000
theorem rule_3235b669d0ec_42 (fen : Nat) :
    check_3235b669d0ec_42 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_3235b669d0ec_42 29999, check_3235b669d0ec_42 30000, check_3235b669d0ec_42 300000, check_3235b669d0ec_42 300001) =
    (false, true, true, false) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文
第四十三条　出租汽车经营者违反本条例第二十四条规定的，由出租汽车管理机构责令其改正，处三百元以上三千元以下罚款，可以并处暂扣三十日以下的车辆营运权证；情节严重的，由原许可单位吊销车辆营运权证。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_3235b669d0ec_43 := inBand 30000 300000
theorem rule_3235b669d0ec_43 (fen : Nat) :
    check_3235b669d0ec_43 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_3235b669d0ec_43 29999, check_3235b669d0ec_43 30000, check_3235b669d0ec_43 300000, check_3235b669d0ec_43 300001) =
    (false, true, true, false) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文
第二十二条　有下列行为之一，经劝阻无效的，医疗机构应当立即向所在地公安机关报警：
（一）聚众占据医疗、办公场所，在医疗机构内拉横幅、设灵堂、贴标语，或者拒不将尸体移放太平间或殡仪馆；
（二）阻碍医务人员依法执业，侮辱、威胁、殴打医务人员或者限制其人身自由，干扰医务人员正常工作、生活；
（三）故意损坏或者窃取、抢夺医疗机构的设施设备等财产或者病历、档案等重要资料；
（四）其他严重影响医疗工作秩序的行为。
任一情形 · 「有下列行为之一，经劝阻无效的，医疗机构应当立即向所在地公安机关报警：」
-/
def check_50d1ce11ad48_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_50d1ce11ad48_22 (x1 x2 x3 x4 : Bool) :
    check_50d1ce11ad48_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_50d1ce11ad48_22, and_assoc]
example : (check_50d1ce11ad48_22 false false false false, check_50d1ce11ad48_22 false false false true, check_50d1ce11ad48_22 true false false false) =
    (false, true, true) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文
第二十七条　承担医疗责任保险的保险机构应当设立医疗纠纷协商理赔部门，依照有关保险法律法规的规定，承担相关的调查、评估、协商、赔付等具体事务。
保险机构参与协商处理医疗纠纷，应当自收齐有关材料之日起五个工作日内，告知医患双方初步调查结果和赔偿意见，并做好解释答复工作。
医患双方认可调查结果和赔偿意见的，应当签署协商协议书；对调查结果或者赔偿意见有异议，协商不成的，可以向医疗纠纷人民调解委员会提出调解申请，也可以通过其他合法途径解决医疗纠纷。
工作日数余量 · 「自收齐有关材料之日起五个工作日内」
-/
def check_50d1ce11ad48_27 := remaining .workday 5
theorem rule_50d1ce11ad48_27 (used : Nat) :
    (∃ r : Int, check_50d1ce11ad48_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_50d1ce11ad48_27 .workday 4, check_50d1ce11ad48_27 .workday 5, check_50d1ce11ad48_27 .workday 6, check_50d1ce11ad48_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文
第三十条　当事人申请调解的，医疗纠纷人民调解委员会应当自收到医疗纠纷调解申请之日起三个工作日内，对符合受理条件的调解申请予以受理并通知当事人。医疗纠纷人民调解委员会也可以主动调解，但当事人一方明确拒绝调解的，不得调解。
医疗纠纷人民调解委员会受理调解申请后，应当告知双方当事人在调解活动中享有的权利和履行的义务。
司法行政部门应当鼓励和支持法律援助机构、法律服务机构及其执业人员，为确有困难的患方提供医疗纠纷处置方面的法律援助。
工作日数余量 · 「自收到医疗纠纷调解申请之日起三个工作日内」
-/
def check_50d1ce11ad48_30 := remaining .workday 3
theorem rule_50d1ce11ad48_30 (used : Nat) :
    (∃ r : Int, check_50d1ce11ad48_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_50d1ce11ad48_30 .workday 2, check_50d1ce11ad48_30 .workday 3, check_50d1ce11ad48_30 .workday 4, check_50d1ce11ad48_30 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文
第五十七条　违反本条例第三十八条规定，擅自设置、移动、涂改或者损毁保护标志牌的，由市或者区（县、市）住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_584f3ba643b1_57 := inBand 1000000 5000000
theorem rule_584f3ba643b1_57 (fen : Nat) :
    check_584f3ba643b1_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_584f3ba643b1_57 999999, check_584f3ba643b1_57 1000000, check_584f3ba643b1_57 5000000, check_584f3ba643b1_57 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文
第五十八条　违反本条例第四十一条规定，在市历史文化名村保护范围内从事禁止性活动之一的，由市和区（县、市）住房和建设等相关行政主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款。
在市历史文化名村核心保护范围内从事禁止性活动，造成严重后果的，对单位并处七十万元以上一百万元以下的罚款，对个人并处七万元以上十万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_584f3ba643b1_58 := inBand 50000000 100000000
theorem rule_584f3ba643b1_58 (fen : Nat) :
    check_584f3ba643b1_58 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_584f3ba643b1_58 49999999, check_584f3ba643b1_58 50000000, check_584f3ba643b1_58 100000000, check_584f3ba643b1_58 100000001) =
    (false, true, true, false) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文
第五十九条　违反本条例第五十一条规定，历史建筑修缮方案未经备案或者未按照备案的修缮方案对历史建筑进行修缮，致使历史建筑受到破坏性影响的，由区（县、市）历史建筑保护主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_584f3ba643b1_59 := inBand 5000000 10000000
theorem rule_584f3ba643b1_59 (fen : Nat) :
    check_584f3ba643b1_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_584f3ba643b1_59 4999999, check_584f3ba643b1_59 5000000, check_584f3ba643b1_59 10000000, check_584f3ba643b1_59 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文
第六十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_584f3ba643b1_62 := reached 20240301
theorem rule_584f3ba643b1_62 (d : Nat) (h : check_584f3ba643b1_62 d) (later : Nat) (le : d ≤ later) :
    check_584f3ba643b1_62 later := reached_later h le
example : ¬ check_584f3ba643b1_62 20240229 ∧ check_584f3ba643b1_62 20240301 := by
  unfold check_584f3ba643b1_62 reached
  decide

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文
第十四条　禁止下列影响古树名木正常生长或者破坏其生长环境的行为：
（一）非法砍伐、挖根、剥树皮；
（二）在古树名木上刻划、钉钉子、攀爬、折枝、架设线缆，缠绕、悬挂物品，灌注有毒有害物质或者以古树名木为支撑物；
（三）在保护范围内新建扩建建筑物和构筑物、挖坑取土、动用明火、排烟、采石、堆放或者倾倒易燃易爆和有毒有害物质；
（四）在保护范围内硬化地面、铺设非通透性材料、构筑非通透性花坛；
（五）法律、法规规定的其他影响古树名木正常生长或者破坏其生长环境的行为。
禁止行为 · 「禁止下列影响古树名木正常生长或者破坏其生长环境的行为：」
-/
def check_e3bf2e6c2ac3_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e3bf2e6c2ac3_14 (x1 x2 x3 x4 x5 : Bool) :
    check_e3bf2e6c2ac3_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e3bf2e6c2ac3_14, and_assoc]
example : (check_e3bf2e6c2ac3_14 false false false false false, check_e3bf2e6c2ac3_14 false false false false true, check_e3bf2e6c2ac3_14 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文
第二十条　古树名木主管部门应当为养护责任人提供必要的养护知识培训，指导其按照技术规范对古树名木进行日常养护，并为其无偿提供专业技术服务。
古树名木主管部门在巡查中发现古树名木树体倾倒、腐朽、枯枝、病虫害、损毁、生长异常等情况，或者接到相关报告的，应当在五个工作日内组织专家开展现场勘验，查明原因，及时采取抢救、复壮、消除安全隐患等措施。
工作日数余量 · 「五个工作日内」
-/
def check_e3bf2e6c2ac3_20 := remaining .workday 5
theorem rule_e3bf2e6c2ac3_20 (used : Nat) :
    (∃ r : Int, check_e3bf2e6c2ac3_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e3bf2e6c2ac3_20 .workday 4, check_e3bf2e6c2ac3_20 .workday 5, check_e3bf2e6c2ac3_20 .workday 6, check_e3bf2e6c2ac3_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文
第二十八条　本规定自2024年11月1日起施行。
施行日 · 「本规定自2024年11月1日起施行。」
-/
def check_e3bf2e6c2ac3_28 := reached 20241101
theorem rule_e3bf2e6c2ac3_28 (d : Nat) (h : check_e3bf2e6c2ac3_28 d) (later : Nat) (le : d ≤ later) :
    check_e3bf2e6c2ac3_28 later := reached_later h le
example : ¬ check_e3bf2e6c2ac3_28 20241031 ∧ check_e3bf2e6c2ac3_28 20241101 := by
  unfold check_e3bf2e6c2ac3_28 reached
  decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第二十一条　国土空间规划经法定程序批准后，任何组织或者个人不得擅自修改。
因国家重大战略调整、重大项目建设或者行政区划调整等情形确需修改国土空间总体规划的，应当经审批机关同意后，依照原编制程序组织修改、报批。
详细规划、相关专项规划有下列情形之一的，应当经规划审批机关同意后，依照原编制程序组织修改、报批：
（一）所依据的有关国土空间规划发生变更的；
（二）经定期评估确需修改的。
任一情形 · 「详细规划、相关专项规划有下列情形之一的，应当经规划审批机关同意后，依照原编制程序组织修改、报批：」
-/
def check_b3a1bd18e58b_21 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b3a1bd18e58b_21 (x1 x2 : Bool) :
    check_b3a1bd18e58b_21 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b3a1bd18e58b_21]
example : (check_b3a1bd18e58b_21 false false, check_b3a1bd18e58b_21 false true, check_b3a1bd18e58b_21 true false) =
    (false, true, true) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第四十四条　零星、小型建设工程以及城镇危房解危工程的规划许可程序可以适当简化。
属于应急抢险工程的，建设单位可以先行施工，但是应当及时报告自然资源和规划主管部门，并在施工之日起五个工作日内补办各项手续。
工作日数余量 · 「五个工作日内」
-/
def check_b3a1bd18e58b_44 := remaining .workday 5
theorem rule_b3a1bd18e58b_44 (used : Nat) :
    (∃ r : Int, check_b3a1bd18e58b_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b3a1bd18e58b_44 .workday 4, check_b3a1bd18e58b_44 .workday 5, check_b3a1bd18e58b_44 .workday 6, check_b3a1bd18e58b_44 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第六十六条　违反本条例第四十三条第三款规定，建设单位或者个人未按照规定在施工现场显著位置公示建设工程规划许可证和设计方案总平面图的，由自然资源和规划主管部门责令限期改正，拒不改正的，对建设单位处五千元以上二万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b3a1bd18e58b_66 := inBand 500000 2000000
theorem rule_b3a1bd18e58b_66 (fen : Nat) :
    check_b3a1bd18e58b_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b3a1bd18e58b_66 499999, check_b3a1bd18e58b_66 500000, check_b3a1bd18e58b_66 2000000, check_b3a1bd18e58b_66 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第六十八条　违反本条例第五十二条规定，建设单位或者个人未按规定放线的，由自然资源和规划主管部门责令停止施工，补办相关手续，可以对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款；造成建设工程移位的，依照本条例第六十五条规定处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b3a1bd18e58b_68 := inBand 1000000 5000000
theorem rule_b3a1bd18e58b_68 (fen : Nat) :
    check_b3a1bd18e58b_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b3a1bd18e58b_68 999999, check_b3a1bd18e58b_68 1000000, check_b3a1bd18e58b_68 5000000, check_b3a1bd18e58b_68 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文
第七十条　违反本条例规定，各级人民政府、自然资源和规划等有关部门及其工作人员，有下列情形之一的，由有权机关责令限期改正并对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法组织编制相关国土空间规划，或者未按法定程序编制、审批、修改相关国土空间规划的；
（二）对不符合法定条件的申请人核发各类规划许可证，或者对符合法定条件的申请人未在法定期限内核发各类规划许可证的；
（三）未依法对经批准的各类国土空间规划、建设工程规划设计方案总平面图以及其他应当公开的规划材料和信息予以公布、公示的；
（四）未依法对国土空间规划编制、实施和国土空间用途管制以及各类建设活动实施监督检查的；
（五）发现违法用地或者违法建设行为，不予查处或者接到投诉、举报后不依法处理的；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，各级人民政府、自然资源和规划等有关部门及其工作人员，有下列情形之一的，由有权机关责令限期改正并对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b3a1bd18e58b_70 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b3a1bd18e58b_70 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b3a1bd18e58b_70 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b3a1bd18e58b_70, and_assoc]
example : (check_b3a1bd18e58b_70 false false false false false false, check_b3a1bd18e58b_70 false false false false false true, check_b3a1bd18e58b_70 true false false false false false) =
    (false, true, true) := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第十五条　新建具有重要地理方位意义的住宅区、楼宇的命名，建设单位应当按照国家、省有关规定向住房和城乡建设主管部门申请命名；未命名前应当使用出让地块编号作为暂用名称。
已建成的具有重要地理方位意义住宅区、楼宇未命名的，由所有权人或者受其委托的管理机构、业主大会或者其授权的业主委员会向住房和城乡建设主管部门申请命名。
市或者县（市）住房和城乡建设主管部门收到申请材料后，应当征求同级地名行政主管部门的意见，并于十个工作日内作出是否同意命名的决定，不予命名的，应当书面告知申请人并说明理由。
具有重要地理方位意义住宅区、楼宇的命名范围和办法由市人民政府另行规定。
工作日数余量 · 「十个工作日内」
-/
def check_f0863ea7d5ca_15 := remaining .workday 10
theorem rule_f0863ea7d5ca_15 (used : Nat) :
    (∃ r : Int, check_f0863ea7d5ca_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_f0863ea7d5ca_15 .workday 9, check_f0863ea7d5ca_15 .workday 10, check_f0863ea7d5ca_15 .workday 11, check_f0863ea7d5ca_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第二十一条　地名标志的设置和维护按照下列规定执行：
（一）行政区域界线界桩，由地名行政主管部门按照国家行政区域界线管理的有关规定办理；
（二）街路巷地名标志，由区（县、市）地名行政主管部门或者镇（乡）人民政府、街道办事处负责设置和维护；
（三）住宅区、楼宇门楼牌由区（县、市）地名行政主管部门负责设置和维护；
（四）除第一项至第三项以外的地名标志，由地名行政主管部门以及有关专业主管部门或者设施建设经营管理单位负责设置和维护。
地名标志应当自地名批准命名、更名之日起六十日内或者竣工验收前设置。
日数余量 · 「自地名批准命名、更名之日起六十日内」
-/
def check_f0863ea7d5ca_21 := remaining .day 60
theorem rule_f0863ea7d5ca_21 (used : Nat) :
    (∃ r : Int, check_f0863ea7d5ca_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f0863ea7d5ca_21 .day 59, check_f0863ea7d5ca_21 .day 60, check_f0863ea7d5ca_21 .day 61, check_f0863ea7d5ca_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第二十四条　区（县、市）人民政府应当将门楼牌号标志和其他地名标志的检查工作纳入基层治理网格化服务管理体系。
网格化服务管理中发现有下列情形之一的，按照相关规定由所在地的地名行政主管部门予以维修、更换或者通知有关建设经营管理单位在三十日内进行维修、更换：
（一）标示的标准地名信息错误或者用字不规范的；
（二）已更名的地名，但地名标志未更改的；
（三）锈蚀、版面褪色、被涂改、遮挡、字迹模糊或者残缺不全的；
（四）破损、污损、存在安全隐患的；
（五）安装位置或者指位错误、不当的。
任一情形 · 「网格化服务管理中发现有下列情形之一的，按照相关规定由所在地的地名行政主管部门予以维修、更换或者通知有关建设经营管理单位在三十日内进行维修、更换：」
-/
def check_f0863ea7d5ca_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f0863ea7d5ca_24 (x1 x2 x3 x4 x5 : Bool) :
    check_f0863ea7d5ca_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f0863ea7d5ca_24, and_assoc]
example : (check_f0863ea7d5ca_24 false false false false false, check_f0863ea7d5ca_24 false false false false true, check_f0863ea7d5ca_24 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第三十三条　测绘地理信息主管部门和地名行政主管部门、专业主管部门应当建立地名地址数据联动更新机制，完善地名地址数据库的资料。
地名行政主管部门应当建立基于空间位置的地名地址数据库，并将地名地址信息通过一体化智能化公共数据平台实时汇集；其他专业主管部门应当在专业设施名称命名后的十五个工作日内将地理信息数据在线归集到一体化智能化公共数据平台。
测绘地理信息主管部门应当在收到相关信息后五个工作日内完成地名地址数据库的更新工作，并通过一体化智能化公共数据平台发布。
工作日数余量 · 「十五个工作日内」
-/
def check_f0863ea7d5ca_33 := remaining .workday 15
theorem rule_f0863ea7d5ca_33 (used : Nat) :
    (∃ r : Int, check_f0863ea7d5ca_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f0863ea7d5ca_33 .workday 14, check_f0863ea7d5ca_33 .workday 15, check_f0863ea7d5ca_33 .workday 16, check_f0863ea7d5ca_33 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文
第四十二条　违反本条例第二十五条第一款规定，有损害地名标志行为的，由地名行政主管部门或者有关专业主管部门按照各自职责，责令限期改正，对责任人员处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f0863ea7d5ca_42 := inBand 100000 500000
theorem rule_f0863ea7d5ca_42 (fen : Nat) :
    check_f0863ea7d5ca_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f0863ea7d5ca_42 99999, check_f0863ea7d5ca_42 100000, check_f0863ea7d5ca_42 500000, check_f0863ea7d5ca_42 500001) =
    (false, true, true, false) := by decide

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文
第三十一条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_e85c6ecd56fb_31 := reached 20180901
theorem rule_e85c6ecd56fb_31 (d : Nat) (h : check_e85c6ecd56fb_31 d) (later : Nat) (le : d ≤ later) :
    check_e85c6ecd56fb_31 later := reached_later h le
example : ¬ check_e85c6ecd56fb_31 20180831 ∧ check_e85c6ecd56fb_31 20180901 := by
  unfold check_e85c6ecd56fb_31 reached
  decide

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文
第二十八条　国家机关及其工作人员在网格化服务管理工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）迟延、隐瞒、阻止网格事件报送，情节严重的；
（二）拖延办理或者拒不办理网格事件，情节严重的；
（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员在网格化服务管理工作中有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_17b46ae77474_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_17b46ae77474_28 (x1 x2 x3 : Bool) :
    check_17b46ae77474_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_17b46ae77474_28, and_assoc]
example : (check_17b46ae77474_28 false false false, check_17b46ae77474_28 false false true, check_17b46ae77474_28 true false false) =
    (false, true, true) := by decide

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文
第二十九条　本条例自2024年4月1日起施行。
施行日 · 「本条例自2024年4月1日起施行。」
-/
def check_17b46ae77474_29 := reached 20240401
theorem rule_17b46ae77474_29 (d : Nat) (h : check_17b46ae77474_29 d) (later : Nat) (le : d ≤ later) :
    check_17b46ae77474_29 later := reached_later h le
example : ¬ check_17b46ae77474_29 20240331 ∧ check_17b46ae77474_29 20240401 := by
  unfold check_17b46ae77474_29 reached
  decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第十条　任何单位和个人均有权劝阻、举报、投诉危害房屋使用安全的行为。
住房和城乡建设行政主管部门、相关行政管理部门和镇（乡）人民政府、街道办事处应当建立健全举报和投诉机制，向社会公开举报和投诉的受理方式，为社会公众监督房屋使用安全管理工作提供便利。
住房和城乡建设行政主管部门、相关行政管理部门和镇（乡）人民政府、街道办事处接到投诉和举报后，对属于本行政机关职责范围内的事项，应当在三个工作日内受理并进行查处，查处结果应当及时反馈给当事人；对不属于本行政机关职责范围内的事项，应当在二个工作日内转送相关行政机关并告知当事人。
工作日数余量 · 「三个工作日内」
-/
def check_2106932b6914_10 := remaining .workday 3
theorem rule_2106932b6914_10 (used : Nat) :
    (∃ r : Int, check_2106932b6914_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2106932b6914_10 .workday 2, check_2106932b6914_10 .workday 3, check_2106932b6914_10 .workday 4, check_2106932b6914_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第十二条　房屋属个人或者单位所有的，所有权人为房屋使用安全责任人。房屋为国家直管或者单位自管公有用房的，其经营管理单位为房屋使用安全责任人。
房屋承租人、借用人等房屋实际使用人应当依照法律、法规的规定以及合同的约定，合理使用房屋并承担相应的房屋安全责任。
有下列情形之一的，房屋承租人、借用人等房屋实际使用人为房屋使用安全责任人：
（一）房屋所有权人下落不明；
（二）房屋权属不清；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，房屋承租人、借用人等房屋实际使用人为房屋使用安全责任人：」
-/
def check_2106932b6914_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2106932b6914_12 (x1 x2 x3 : Bool) :
    check_2106932b6914_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2106932b6914_12, and_assoc]
example : (check_2106932b6914_12 false false false, check_2106932b6914_12 false false true, check_2106932b6914_12 true false false) =
    (false, true, true) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第三十四条　房屋安全鉴定机构应当在三个工作日内作出是否受理房屋安全鉴定申请的决定，并在二十日内出具房屋安全鉴定报告；有明显险情的房屋，应当立即受理并进行鉴定。房屋结构复杂、鉴定难度较大，在规定期限内不能鉴定完毕的，应当根据实际情况提出阶段性鉴定意见，并在六十日内出具房屋安全鉴定报告。
房屋安全鉴定机构应当根据相关专业规范、标准和规程进行房屋安全鉴定。鉴定时，应当有两名以上鉴定人员参加，鉴定人员应当具有相应的鉴定资质。有关单位或者个人应当配合鉴定人员进行正常的房屋安全鉴定活动。对结构特殊、环境复杂的鉴定项目，房屋安全鉴定机构可以聘请专家或者请求有关部门派员参与鉴定。
房屋安全鉴定报告应当送达鉴定申请人；对鉴定为危险房屋的，还应当同时送达房屋所在地的县（市）区住房和城乡建设行政主管部门。
工作日数余量 · 「三个工作日内」
-/
def check_2106932b6914_34 := remaining .workday 3
theorem rule_2106932b6914_34 (used : Nat) :
    (∃ r : Int, check_2106932b6914_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2106932b6914_34 .workday 2, check_2106932b6914_34 .workday 3, check_2106932b6914_34 .workday 4, check_2106932b6914_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第三十七条　县（市）区住房和城乡建设行政主管部门应当在接到危险房屋安全鉴定报告之日起三个工作日内，向房屋使用安全责任人发出《危险房屋督促解危通知书》，提出对危险房屋的处理意见和解危期限，同时抄告市场监管、安全生产监督等相关行政管理部门和镇（乡）人民政府、街道办事处。
县（市）区住房和城乡建设行政主管部门和危险房屋所在地镇（乡）人民政府、街道办事处应当做好危险房屋的解危督促和协调工作。
工作日数余量 · 「三个工作日内」
-/
def check_2106932b6914_37 := remaining .workday 3
theorem rule_2106932b6914_37 (used : Nat) :
    (∃ r : Int, check_2106932b6914_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2106932b6914_37 .workday 2, check_2106932b6914_37 .workday 3, check_2106932b6914_37 .workday 4, check_2106932b6914_37 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第五十一条　房屋使用安全责任人或者使用人有本条例第二十三条规定行为的，由房屋所在地县（市）区住房和城乡建设行政主管部门责令停止违法行为、限期采取恢复原状或者维修加固等排除危害措施；拒不停止违法行为或者逾期不采取排除危害措施，未涉及变动房屋建筑主体和承重结构的，处一万元以上五万元以下罚款；涉及违法变动房屋建筑主体和承重结构的，依照《中华人民共和国建筑法》、国务院《建设工程质量管理条例》等法律、法规的规定处理。
房屋使用安全责任人或者使用人有本条例第二十三条第（六）项行为，涉及违反城乡规划法律、法规的，由房屋所在地县（市）区城乡规划行政主管部门依照城乡规划法律、法规的规定处理。
建筑装饰装修企业违反本条例第二十三条规定实施装修的，由房屋所在地县（市）区住房和城乡建设行政主管部门责令停止违法行为，处五万元以上十万元以下罚款。
违反本条例第二十三条规定，造成毗邻房屋结构损坏或者影响房屋使用功能的，毗邻房屋所有权人或者使用人可以要求侵权人停止侵害、及时采取加固、修补、拆除等措施，并赔偿相应的损失。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2106932b6914_51 := inBand 1000000 5000000
theorem rule_2106932b6914_51 (fen : Nat) :
    check_2106932b6914_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2106932b6914_51 999999, check_2106932b6914_51 1000000, check_2106932b6914_51 5000000, check_2106932b6914_51 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第五十二条　违反本条例第二十四条第一款规定，非住宅房屋涉及建筑主体或者承重结构变动的装修工程，没有设计方案擅自施工的，依照《中华人民共和国建筑法》、国务院《建设工程质量管理条例》的规定处理；涉及超过设计标准加大房屋使用荷载的装修工程，没有设计方案擅自施工的，由房屋所在地县（市）区住房和城乡建设行政主管部门责令停止违法行为、采取恢复原状或者维修加固等排除危害措施，处五万元以上十万元以下罚款，情节严重的，处十万元以上二十万元以下罚款。
依照前款规定，房屋使用安全责任人采取恢复原状或者维修加固等排除危害措施的，应当委托具有相应专业施工资质的施工企业实施。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2106932b6914_52 := inBand 5000000 10000000
theorem rule_2106932b6914_52 (fen : Nat) :
    check_2106932b6914_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2106932b6914_52 4999999, check_2106932b6914_52 5000000, check_2106932b6914_52 10000000, check_2106932b6914_52 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第五十五条　违反本条例第三十一条规定，大型公共建筑房屋使用安全责任人未及时申请房屋安全鉴定的，由房屋所在地县（市）区住房和城乡建设行政主管部门责令限期提出申请；逾期不提出申请的，处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2106932b6914_55 := inBand 5000000 10000000
theorem rule_2106932b6914_55 (fen : Nat) :
    check_2106932b6914_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2106932b6914_55 4999999, check_2106932b6914_55 5000000, check_2106932b6914_55 10000000, check_2106932b6914_55 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第五十六条　违反本条例第三十二条规定，建设单位未及时申请房屋结构安全影响鉴定的，由房屋所在地县（市）区住房和城乡建设行政主管部门责令限期提出申请；逾期不提出申请的，处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_2106932b6914_56 := inBand 5000000 10000000
theorem rule_2106932b6914_56 (fen : Nat) :
    check_2106932b6914_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_2106932b6914_56 4999999, check_2106932b6914_56 5000000, check_2106932b6914_56 10000000, check_2106932b6914_56 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第五十七条　受委托进行房屋安全鉴定或者房屋检测、测绘、设计复核的单位出具虚假鉴定报告或者相关资料的，由所在地县（市）区住房和城乡建设行政主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款，并依法取消或者提请有关机关依法取消其相应资质；造成损失的，依法予以赔偿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2106932b6914_57 := inBand 1000000 5000000
theorem rule_2106932b6914_57 (fen : Nat) :
    check_2106932b6914_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2106932b6914_57 999999, check_2106932b6914_57 1000000, check_2106932b6914_57 5000000, check_2106932b6914_57 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文
第五十八条　违反本条例第四十八条第一款规定，房屋使用安全责任人将未依照规定采取安全防范措施、解危处置措施的危险房屋出租的，由房屋所在地县（市）区住房和城乡建设行政主管部门责令限期改正，没收违法所得；逾期不改正的，处违法所得一倍以上五倍以下罚款，没有违法所得或者违法所得不足一千元的，处一千元以上一万元以下罚款。
违反本条例第四十八条第二款规定，将未依照规定采取安全防范措施、解危处置措施的危险房屋作为生产经营场所，不具备安全生产条件的，由负有安全生产监督行政管理职责的部门依照安全生产法律、法规的规定处理。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_2106932b6914_58 := inBand 100000 1000000
theorem rule_2106932b6914_58 (fen : Nat) :
    check_2106932b6914_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_2106932b6914_58 99999, check_2106932b6914_58 100000, check_2106932b6914_58 1000000, check_2106932b6914_58 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文
第四十四条　违反本条例第二十三条规定，将再生水管道与生活饮用水管道连接的，由排水主管部门责令改正，处五万元以上十万元以下罚款；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6ce645655e0c_44 := inBand 5000000 10000000
theorem rule_6ce645655e0c_44 (fen : Nat) :
    check_6ce645655e0c_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6ce645655e0c_44 4999999, check_6ce645655e0c_44 5000000, check_6ce645655e0c_44 10000000, check_6ce645655e0c_44 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文
第四十五条　违反本条例第二十四条第一款规定，对外供应不符合国家有关强制性标准的再生水的，由排水主管部门责令改正，处五万元以上十万元以下罚款；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6ce645655e0c_45 := inBand 5000000 10000000
theorem rule_6ce645655e0c_45 (fen : Nat) :
    check_6ce645655e0c_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6ce645655e0c_45 4999999, check_6ce645655e0c_45 5000000, check_6ce645655e0c_45 10000000, check_6ce645655e0c_45 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文
第五十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_6ce645655e0c_50 := reached 20210701
theorem rule_6ce645655e0c_50 (d : Nat) (h : check_6ce645655e0c_50 d) (later : Nat) (le : d ≤ later) :
    check_6ce645655e0c_50 later := reached_later h le
example : ¬ check_6ce645655e0c_50 20210630 ∧ check_6ce645655e0c_50 20210701 := by
  unfold check_6ce645655e0c_50 reached
  decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第六条　任何单位和个人都有享受良好城市绿化环境的权利，有保护城市绿化设施和环境的义务，对损害、破坏城市绿化的行为，有权进行劝阻、投诉、举报。
城市绿化行政主管部门应当向社会公布受理投诉、举报的电话和其他联系方式；接到投诉、举报后，应当及时调查处理，并在受理之日起十日内将处理情况书面答复投诉人、举报人。
市和区县（市）人民政府及其有关行政主管部门应当对在城市绿化工作中做出显著成绩的单位和个人给予表彰、奖励。
日数余量 · 「十日内」
-/
def check_ff74d3ef57ae_6 := remaining .day 10
theorem rule_ff74d3ef57ae_6 (used : Nat) :
    (∃ r : Int, check_ff74d3ef57ae_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ff74d3ef57ae_6 .day 9, check_ff74d3ef57ae_6 .day 10, check_ff74d3ef57ae_6 .day 11, check_ff74d3ef57ae_6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第二十三条　城市绿地建设工程竣工后，建设单位应当组织设计、施工、监理等单位进行竣工验收。验收合格的，方可交付使用。
建设单位应当在城市绿地建设工程竣工验收合格后十五个工作日内，将竣工验收相关资料档案报送所在地的城市绿化行政主管部门。
工作日数余量 · 「十五个工作日内」
-/
def check_ff74d3ef57ae_23 := remaining .workday 15
theorem rule_ff74d3ef57ae_23 (used : Nat) :
    (∃ r : Int, check_ff74d3ef57ae_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ff74d3ef57ae_23 .workday 14, check_ff74d3ef57ae_23 .workday 15, check_ff74d3ef57ae_23 .workday 16, check_ff74d3ef57ae_23 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第三十六条　禁止下列损害城市绿地的行为：
（一）依树盖房、搭棚、架设天线、晾晒衣物、悬挂设施、捆绑树身；
（二）绿地内饲养家禽、放牧、捕猎、打鸟；
（三）绿地内挖土取石、堆放物品、停放车辆、倾倒废弃物、野炊；
（四）进入设有明示禁入标志的绿地或者在绿地内露宿；
（五）绿地内私自搭架或者开垦种植；
（六）公园绿地水域内游泳、洗衣物和在禁钓区垂钓；
（七）破坏草坪、绿篱、花卉、树木；
（八）损坏城市绿化设施；
（九）其他损害城市绿地的行为。
禁止行为 · 「禁止下列损害城市绿地的行为：」
-/
def check_ff74d3ef57ae_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_ff74d3ef57ae_36 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_ff74d3ef57ae_36 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_ff74d3ef57ae_36, and_assoc]
example : (check_ff74d3ef57ae_36 false false false false false false false false false, check_ff74d3ef57ae_36 false false false false false false false false true, check_ff74d3ef57ae_36 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第四十二条　违反本条例第二十七条第一款规定，养护管理责任人未按照绿地技术规范进行养护的，由城市绿化行政主管部门责令改正；逾期不改正的，给予警告，并处一千元以上五千元以下罚款；造成绿地损失的，依法赔偿损失，处五千元以上一万元以下罚款；造成较大面积树木、花草枯死、严重病虫害的，依法赔偿损失，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_ff74d3ef57ae_42 := inBand 100000 500000
theorem rule_ff74d3ef57ae_42 (fen : Nat) :
    check_ff74d3ef57ae_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_ff74d3ef57ae_42 99999, check_ff74d3ef57ae_42 100000, check_ff74d3ef57ae_42 500000, check_ff74d3ef57ae_42 500001) =
    (false, true, true, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第四十六条　违反本条例第三十六条规定，损害城市绿地的，由城市绿化行政主管部门责令停止违法行为，可以按照以下规定处罚款；造成损失的，依法赔偿损失；构成违反治安管理处罚行为的，依照《中华人民共和国治安管理处罚法》的有关规定处罚：
（一）有第一项至第六项行为的，处五十元以上五百元以下罚款；情节严重的，处五百元以上以上二千元以下罚款；
（二）有第七项、第八项行为的，处造价一至二倍罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ff74d3ef57ae_46 := inBand 5000 50000
theorem rule_ff74d3ef57ae_46 (fen : Nat) :
    check_ff74d3ef57ae_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ff74d3ef57ae_46 4999, check_ff74d3ef57ae_46 5000, check_ff74d3ef57ae_46 50000, check_ff74d3ef57ae_46 50001) =
    (false, true, true, false) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文
第五十条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_ff74d3ef57ae_50 := reached 20180301
theorem rule_ff74d3ef57ae_50 (d : Nat) (h : check_ff74d3ef57ae_50 d) (later : Nat) (le : d ≤ later) :
    check_ff74d3ef57ae_50 later := reached_later h le
example : ¬ check_ff74d3ef57ae_50 20180228 ∧ check_ff74d3ef57ae_50 20180301 := by
  unfold check_ff74d3ef57ae_50 reached
  decide

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文
第四十四条　违反本条例规定，基层医疗卫生机构、专业公共卫生机构及其工作人员有下列行为之一的，由卫生健康主管部门责令改正，并由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不按照规定提供基本公共卫生服务的；
（二）在提供基层公共卫生服务时违规收取费用的；
（三）泄露居民电子健康档案信息或者将其违法用作医疗和基本公共卫生服务以外用途的；
（四）不按照规定配合做好公共卫生应急处理，导致出现严重不良后果的；
（五）违反本条例规定的其他行为。
任一情形 · 「违反本条例规定，基层医疗卫生机构、专业公共卫生机构及其工作人员有下列行为之一的，由卫生健康主管部门责令改正，并由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_13ec7d6d111d_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_13ec7d6d111d_44 (x1 x2 x3 x4 x5 : Bool) :
    check_13ec7d6d111d_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_13ec7d6d111d_44, and_assoc]
example : (check_13ec7d6d111d_44 false false false false false, check_13ec7d6d111d_44 false false false false true, check_13ec7d6d111d_44 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文
第四十六条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_13ec7d6d111d_46 := reached 20240701
theorem rule_13ec7d6d111d_46 (d : Nat) (h : check_13ec7d6d111d_46 d) (later : Nat) (le : d ≤ later) :
    check_13ec7d6d111d_46 later := reached_later h le
example : ¬ check_13ec7d6d111d_46 20240630 ∧ check_13ec7d6d111d_46 20240701 := by
  unfold check_13ec7d6d111d_46 reached
  decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第五十三条　违反本条例规定，有下列行为之一的，由环境保护主管部门责令停止排污或者限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）违反本条例第十三条规定，未取得排污许可证或者违反排污许可证的要求排放大气污染物的；
（二）违反本条例第十四条规定，超过大气污染物排放和控制标准排放大气污染物的；
（三）通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启烟道旁路、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物的。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_32273f68a95a_53 := inBand 10000000 100000000
theorem rule_32273f68a95a_53 (fen : Nat) :
    check_32273f68a95a_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_32273f68a95a_53 9999999, check_32273f68a95a_53 10000000, check_32273f68a95a_53 100000000, check_32273f68a95a_53 100000001) =
    (false, true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第五十四条　违反本条例规定，有下列行为之一的，由环境保护主管部门责令改正，处二万元以上二十万元以下的罚款：
（一）违反本条例第十五条第二款、第三十二条规定，不按照规定公开大气污染物排放、治理和设施运行等信息的；
（二）违反本条例第十六条规定，未按照规定对所排放的大气污染物进行监测并保存原始监测记录的，或者未按照规定安装大气污染物排放自动监测设备并保持正常使用的，或者未按照规定与环境保护主管部门的监测网络联网的；
（三）违反本条例第二十七条第二款规定，工业园区管理机构未安装大气污染监测系统或者未与环境保护主管部门的监测网络联网的；
（四）违反本条例第二十九条第一款规定，石油、化工以及生产、使用和储存挥发性有机溶剂的企业未建立泄漏检测与修复制度的；
（五）违反本条例第二十九条第二款规定，储油储气库、加油加气站、油品运输车辆、原油和成品油码头等，未按照规定配备油气回收装置并保持正常使用的；
（六）违反本条例第三十条规定，石油化工以及生产、使用、储存挥发性有机溶剂的企业在计划维修、检修过程中未按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制的。
有前款第一、二、四、五、六项规定的违法行为，拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_32273f68a95a_54 := inBand 2000000 20000000
theorem rule_32273f68a95a_54 (fen : Nat) :
    check_32273f68a95a_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_32273f68a95a_54 1999999, check_32273f68a95a_54 2000000, check_32273f68a95a_54 20000000, check_32273f68a95a_54 20000001) =
    (false, true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第五十六条　违反本条例第四十四条第二款规定，建设工程施工现场未设置车辆冲洗设施或者未设置泥浆沉淀、排水设施的，施工车辆带泥上路的，或者中心城区内规模以上建设项目的施工现场应当安装而未安装视频监控系统或者未与监管部门联网的，由住房和城乡建设、城市管理、交通运输、水利部门按照各自职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_32273f68a95a_56 := inBand 1000000 10000000
theorem rule_32273f68a95a_56 (fen : Nat) :
    check_32273f68a95a_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_32273f68a95a_56 999999, check_32273f68a95a_56 1000000, check_32273f68a95a_56 10000000, check_32273f68a95a_56 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第五十七条　违反本条例第四十五条规定，装卸和运输煤炭、垃圾、渣土、砂石、土方、灰浆、混凝土等散装、流体物料的车辆，未采取密闭装置防止物料遗撒的，由公安机关交通管理、交通运输等部门按照各自职责责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_32273f68a95a_57 := inBand 200000 2000000
theorem rule_32273f68a95a_57 (fen : Nat) :
    check_32273f68a95a_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_32273f68a95a_57 199999, check_32273f68a95a_57 200000, check_32273f68a95a_57 2000000, check_32273f68a95a_57 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第五十八条　违反本条例第四十六条规定，散装货物的港口码头和露天仓库等场所未采取防尘措施的，或者大型煤场、物料堆场、混凝土搅拌站未建立密闭料仓和传送装置的，由环境保护主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_32273f68a95a_58 := inBand 1000000 10000000
theorem rule_32273f68a95a_58 (fen : Nat) :
    check_32273f68a95a_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_32273f68a95a_58 999999, check_32273f68a95a_58 1000000, check_32273f68a95a_58 10000000, check_32273f68a95a_58 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第五十九条　违反本条例第四十九条第二款规定，餐饮服务业经营者未使用清洁能源作为燃料，排放油烟的餐饮服务业经营者未安装或者不正常使用油烟净化设施、超过排放标准排放油烟的或者将油烟直接排入下水管道的，由城市管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
违反本条例第四十九条第四款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理部门责令改正，拒不改正的，予以关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_32273f68a95a_59 := inBand 500000 5000000
theorem rule_32273f68a95a_59 (fen : Nat) :
    check_32273f68a95a_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_32273f68a95a_59 499999, check_32273f68a95a_59 500000, check_32273f68a95a_59 5000000, check_32273f68a95a_59 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第六十条　违反本条例第五十条规定，在禁止区域内从事露天烧烤活动或者为露天烧烤活动提供场地的，由城市管理部门、风景名胜区管理部门、水源地保护管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款。
罚款区间 · 「五百元以上二万元以下的罚款」
-/
def check_32273f68a95a_60 := inBand 50000 2000000
theorem rule_32273f68a95a_60 (fen : Nat) :
    check_32273f68a95a_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_32273f68a95a_60 49999, check_32273f68a95a_60 50000, check_32273f68a95a_60 2000000, check_32273f68a95a_60 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文
第六十一条　违反本条例第五十一条第一款规定，露天焚烧秸秆的，由环境保护主管部门责令改正，并可以处五百元以上二千元以下的罚款。
违反本条例第五十一条第一款、第二款规定，露天焚烧落叶、木柴、树木等产生烟尘污染的物质的，或者露天焚烧生活垃圾的，由城市管理部门责令改正，并可以处五百元以上二千元以下的罚款。
违反本条例第五十一条第二款、第三款规定，露天焚烧沥青、油毡、橡胶、塑料、皮革、工业垃圾等产生有毒有害或者强烈异味气体的物质的、或者在禁止区域贮存、加工、制造或者使用产生异味、恶臭气体的物质的，由环境保护主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_32273f68a95a_61 := inBand 1000000 10000000
theorem rule_32273f68a95a_61 (fen : Nat) :
    check_32273f68a95a_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_32273f68a95a_61 999999, check_32273f68a95a_61 1000000, check_32273f68a95a_61 10000000, check_32273f68a95a_61 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文
第四十七条　学前教育机构有下列情形之一的，由教育行政部门责令限期改正，予以警告，并可处一千元以上一万元以下罚款；情节严重的，责令停止招生、吊销办学许可证；构成犯罪的，依法追究刑事责任：
（一）教育设施设备不符合国家卫生标准或者安全标准，危害儿童生命安全或者身体健康的；
（二）保育教育的内容、方法违背儿童成长规律，损害儿童身心健康的；
（三）组织儿童参加商业性活动的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7fec29b3729d_47 := inBand 100000 1000000
theorem rule_7fec29b3729d_47 (fen : Nat) :
    check_7fec29b3729d_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7fec29b3729d_47 99999, check_7fec29b3729d_47 100000, check_7fec29b3729d_47 1000000, check_7fec29b3729d_47 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文
第三十七条　发生学校安全事故，学校应当及时调查事故原因；情形严重的，由主管的教育行政部门会同学校及有关部门、保险机构和当事人委托的代理人组成调查组调查。
调查组应在事故发生之日起三十日内向教育行政部门提交调查报告。
日数余量 · 「三十日内」
-/
def check_d0bbd11e06a9_37 := remaining .day 30
theorem rule_d0bbd11e06a9_37 (used : Nat) :
    (∃ r : Int, check_d0bbd11e06a9_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d0bbd11e06a9_37 .day 29, check_d0bbd11e06a9_37 .day 30, check_d0bbd11e06a9_37 .day 31, check_d0bbd11e06a9_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第四十二条　违反本条例第十三条第三款规定，未经批准擅自拆除居家养老服务用房的，由民政部门责令限期改正；逾期不改正的，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_ee6df81f37b6_42 := inBand 5000000 50000000
theorem rule_ee6df81f37b6_42 (fen : Nat) :
    check_ee6df81f37b6_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_ee6df81f37b6_42 4999999, check_ee6df81f37b6_42 5000000, check_ee6df81f37b6_42 50000000, check_ee6df81f37b6_42 50000001) =
    (false, true, true, false) := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文
第四十七条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_ee6df81f37b6_47 := reached 20181001
theorem rule_ee6df81f37b6_47 (d : Nat) (h : check_ee6df81f37b6_47 d) (later : Nat) (le : d ≤ later) :
    check_ee6df81f37b6_47 later := reached_later h le
example : ¬ check_ee6df81f37b6_47 20180930 ∧ check_ee6df81f37b6_47 20181001 := by
  unfold check_ee6df81f37b6_47 reached
  decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第三十条　有下列情形之一的，不得设置户外广告设施：
（一）利用交通安全设施、交通标志的；
（二）利用行道树或者损毁绿地的；
（三）影响市政公共设施、交通安全设施、交通标志使用的；
（四）妨碍他人生产经营或者影响居民生活、影响他人对建（构）筑物合法使用权益的；
（五）在国家机关、文物保护单位和名胜风景点的建筑控制地带内的；
（六）利用危险建（构）筑物及其他危险设施的；
（七）损害城市容貌的；
（八）法律、法规、规章规定的其他禁止设置的情形。
任一情形 · 「有下列情形之一的，不得设置户外广告设施：」
-/
def check_df9634484fae_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_df9634484fae_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_df9634484fae_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_df9634484fae_30, and_assoc]
example : (check_df9634484fae_30 false false false false false false false false, check_df9634484fae_30 false false false false false false false true, check_df9634484fae_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第三十九条　任何单位、个人应当维护城市环境卫生，禁止下列行为：
（一）随地吐痰、便溺；
（二）不按规定丢弃果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
（三）不按规定倾倒生活垃圾、污水、粪便；
（四）在露天场所和垃圾收集容器内焚烧树叶、木柴、垃圾或者其他废弃物；
（五）法律、法规、规章规定的其他影响城市环境卫生的行为。
禁止行为 · 「任何单位、个人应当维护城市环境卫生，禁止下列行为：」
-/
def check_df9634484fae_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df9634484fae_39 (x1 x2 x3 x4 x5 : Bool) :
    check_df9634484fae_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df9634484fae_39, and_assoc]
example : (check_df9634484fae_39 false false false false false, check_df9634484fae_39 false false false false true, check_df9634484fae_39 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第六十一条　市和区县(市)市容环境卫生主管部门和综合行政执法部门应当建立信息化管理制度、执法巡查制度、市容环境卫生投诉、举报受理制度，及时发现和查处违反市容环境卫生管理规定的行为。
任何人发现违反市容环境卫生管理规定、损害市容环境卫生的行为，均有权劝阻并向市容环境卫生主管部门投诉、举报。市容环境卫生主管部门应当对投诉、举报认真进行调查处理，并在十日内将处理意见答复投诉人、举报人。
日数余量 · 「十日内」
-/
def check_df9634484fae_61 := remaining .day 10
theorem rule_df9634484fae_61 (used : Nat) :
    (∃ r : Int, check_df9634484fae_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_df9634484fae_61 .day 9, check_df9634484fae_61 .day 10, check_df9634484fae_61 .day 11, check_df9634484fae_61 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第六十六条　违反本条例有关建筑物、构筑物容貌管理规定的，责令限期改正；逾期不改正的，依照下列规定处以罚款：
（一）违反第十八条规定，建筑物外立面装修和有关缆线架设不符合城市容貌标准的，处五千元以上二万元以下的罚款；
（二）违反第二十条规定，未设置有关隔离设施的，处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_df9634484fae_66 := inBand 500000 2000000
theorem rule_df9634484fae_66 (fen : Nat) :
    check_df9634484fae_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_df9634484fae_66 499999, check_df9634484fae_66 500000, check_df9634484fae_66 2000000, check_df9634484fae_66 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第六十七条　违反本条例有关道路容貌管理规定的，责令改正；拒不改正的，依照下列规定处以罚款：
（一）违反第二十四条规定，主要道路两侧和广场上有关公用设施的设置不符合城市容貌标准的，处五十元以上五百元以下的罚款；
（二）违反第二十六条第二款规定，排油烟口、排污水口的设置不符合城市容貌标准的，对单位处一千元以上三千元以下的罚款，对个人处五百元以上一千元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_df9634484fae_67 := inBand 5000 50000
theorem rule_df9634484fae_67 (fen : Nat) :
    check_df9634484fae_67 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_df9634484fae_67 4999, check_df9634484fae_67 5000, check_df9634484fae_67 50000, check_df9634484fae_67 50001) =
    (false, true, true, false) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第六十八条　违反本条例有关户外广告设施容貌管理规定，未将户外广告设施设置的有关材料报送备案的，责令限期报送；逾期不报送的，处二百元以上一千元以下的罚款。
有下列情形之一的，责令限期改造或者拆除；逾期不改造或者拆除的，处一千元以上一万元以下的罚款：
（一）户外广告设施设置违反设置规划和设置技术规范，不符合城市容貌标准，存在安全隐患的；
（二）未经批准擅自设置户外广告设施的；
（三）户外广告设施设置期限届满未申请办理延期手续且未拆除户外广告设施的。
前款第（二）项、第（三）项规定的情形，涉及规划管理等有关法律、法规的，由规划等部门依法予以处理。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_df9634484fae_68 := inBand 20000 100000
theorem rule_df9634484fae_68 (fen : Nat) :
    check_df9634484fae_68 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_df9634484fae_68 19999, check_df9634484fae_68 20000, check_df9634484fae_68 100000, check_df9634484fae_68 100001) =
    (false, true, true, false) := by decide

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文
第六十九条　违反本条例有关环境卫生管理规定的，依照下列规定予以处理：
（一）违反本条例第四十五条规定，随意倾倒、抛洒、堆放生活垃圾的，责令限期清除，对单位处五千元以上五万元以下的罚款；对个人处二百元以下的罚款；
（二）违反本条例第四十八条规定，未经许可从事餐厨垃圾收集、运输或者处置活动的，责令限期改正；逾期不改正的，处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款；餐厨垃圾产生单位将餐厨垃圾交由本条例第四十八条规定以外的单位、个人收运或者处置的，责令限期改正；逾期不改正的，处两千元以上五千元以下罚款；情节严重的，处五千元以上两万元以下罚款；餐厨垃圾收集、运输单位将收运的餐厨垃圾交由本条例第四十八条规定以外的单位、个人处置的，责令限期改正，处五千元以上两万元以下罚款；情节严重的，处两万元以上五万元以下罚款。
（三）违反本条例第五十一条第一款规定，施工单位、建筑垃圾消纳场所、中转场所经营单位未采取建筑垃圾管理措施防止尘土飞扬的，责令限期改正，处一万元以上十万元以下的罚款；逾期不改正的，责令停工整治；施工单位、建筑垃圾消纳场所、中转场所经营单位未采取建筑垃圾管理措施防止污水流溢、污染道路的，责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
（四）违反本条例第五十二条规定，未经核准擅自处置建筑垃圾或未按照核准的内容处置建筑垃圾的，责令限期改正，处一万元以上五万元以下罚款；产生严重后果的，处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_df9634484fae_69 := inBand 500000 5000000
theorem rule_df9634484fae_69 (fen : Nat) :
    check_df9634484fae_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_df9634484fae_69 499999, check_df9634484fae_69 500000, check_df9634484fae_69 5000000, check_df9634484fae_69 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文
第二十二条　在城市道路管理范围内，禁止下列行为：
（一）擅自占用、挖掘城市道路或者改变道路结构；
（二）履带车、铁轮车或者超重、超高、超长车辆擅自行驶；
（三）机动车在非指定道路试刹车；
（四）擅自建设建（构）筑物或者设置管线、标志等设施；
（五）擅自开设进出通道或者坡道；
（六）直接在路面上搅拌、存放水泥、砂浆、混凝土以及其他拌和物；
（七）擅自占道从事生产、经营活动；
（八）冲洗或者修理、保养车辆；
（九）倾倒、焚烧、洒漏、堆积、晾晒物品，排放污水，挖掘取土，设置路障；
（十）运载的货物拖刮、污染路面或者用重物击打路面；
（十一）其他损害、侵占城市道路的行为。
禁止行为 · 「在城市道路管理范围内，禁止下列行为：」
-/
def check_d9814042bbfa_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_d9814042bbfa_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_d9814042bbfa_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_d9814042bbfa_22, and_assoc]
example : (check_d9814042bbfa_22 false false false false false false false false false false false, check_d9814042bbfa_22 false false false false false false false false false false true, check_d9814042bbfa_22 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文
第四十四条　在城市照明设施范围内，禁止下列行为：
（一）擅自拆除、迁移、改动、占用城市照明设施；
（二）私自接用或者关闭城市照明电源；
（三）在城市照明专用地下电缆或者管道上挖掘、钻探、打桩、堆压物品；
（四）在城市照明设施周围堆放物品，搭建建（构）筑物；
（五）其他损坏、侵占城市照明设施的行为。
禁止行为 · 「在城市照明设施范围内，禁止下列行为：」
-/
def check_d9814042bbfa_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d9814042bbfa_44 (x1 x2 x3 x4 x5 : Bool) :
    check_d9814042bbfa_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d9814042bbfa_44, and_assoc]
example : (check_d9814042bbfa_44 false false false false false, check_d9814042bbfa_44 false false false false true, check_d9814042bbfa_44 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文
第五十条　违反本条例第四十四条规定，由市政设施主管部门责令限期改正，对个人处二百元以上一千元以下罚款；对单位处三千元以上三万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d9814042bbfa_50 := inBand 20000 100000
theorem rule_d9814042bbfa_50 (fen : Nat) :
    check_d9814042bbfa_50 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d9814042bbfa_50 19999, check_d9814042bbfa_50 20000, check_d9814042bbfa_50 100000, check_d9814042bbfa_50 100001) =
    (false, true, true, false) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文
第九条　建设单位开展工程建设，应当确保广播电视设施的安全和广播电视信号的正常传输。
建设工程施工前，建设单位应当向建设工程所在地区县（市）广播电视主管部门查询施工范围内广播电视设施分布情况等资料，广播电视主管部门应当在建设单位提出查询申请之日起五个工作日内提供。
工程建设可能影响广播电视设施正常使用的，建设单位应当在开工十日前告知广播电视设施管理单位，并采取必要的保护措施。广播电视设施管理单位可以指派专业人员现场指导。因施工不当造成广播电视设施损坏的，依法承担法律责任。
工程建设确需广播电视设施搬迁的，依照国务院《广播电视设施保护条例》有关规定执行。
工作日数余量 · 「五个工作日内」
-/
def check_645e77e2a964_9 := remaining .workday 5
theorem rule_645e77e2a964_9 (used : Nat) :
    (∃ r : Int, check_645e77e2a964_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_645e77e2a964_9 .workday 4, check_645e77e2a964_9 .workday 5, check_645e77e2a964_9 .workday 6, check_645e77e2a964_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文
第十条　广播电视设施的安全受法律保护。广播电视设施管理单位应当在广播电视设施周围设立保护标志，标明保护要求。禁止任何单位或者个人实施下列行为：
（一）向天线、馈线、卫星地面站、微波传送设施、塔桅（杆）以及附属设施射击或者投掷物品；
（二）在广播电视台（站）、广播电视网络机房周围一百五十米范围内燃放烟花爆竹、燃烧废弃物；
（三）在标志埋设广播电视地下缆线线路的地面上倾倒垃圾、矿渣；
（四）在广播电视传送线路上随意铺设其他线路；
（五）法律、法规规定的其他危及广播电视设施安全的行为。
禁止行为 · 「禁止任何单位或者个人实施下列行为：」
-/
def check_645e77e2a964_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_645e77e2a964_10 (x1 x2 x3 x4 x5 : Bool) :
    check_645e77e2a964_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_645e77e2a964_10, and_assoc]
example : (check_645e77e2a964_10 false false false false false, check_645e77e2a964_10 false false false false true, check_645e77e2a964_10 true false false false false) =
    (false, true, true) := by decide

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文
第三十一条　违反本条例第十条第一项至第四项规定，危及广播电视设施安全的，由市或者区县（市）广播电视主管部门责令改正，予以警告，对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款；情节严重的，对个人处一千元以上一万元以下罚款，对单位处五千元以上二万元以下罚款。造成广播电视设施损坏的，依法赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_645e77e2a964_31 := inBand 20000 100000
theorem rule_645e77e2a964_31 (fen : Nat) :
    check_645e77e2a964_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_645e77e2a964_31 19999, check_645e77e2a964_31 20000, check_645e77e2a964_31 100000, check_645e77e2a964_31 100001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第二十三条　向市容环境卫生主管部门申请核发核准文件，可以通过政务服务网或者政务服务窗口等提交相关材料。
市容环境卫生主管部门应当自收到申请材料之日起十日内出具审核意见。符合本条例第二十二条规定条件的，应当予以核准，并向申请单位核发核准文件，在建筑垃圾管理服务信息平台公布运输单位名称、车型、号牌；不予核准的，应当说明理由。核准文件的有效期为二至五年。市容环境卫生主管部门应当对运输单位实施核准情况定期进行核查、评估，并作为延续核准的依据，相关情况和结果应当向社会公开。
核准文件的内容发生变化的，运输单位应当及时办理变更手续。
鼓励建筑垃圾资源化利用企业从事建筑垃圾运输业务。
日数余量 · 「自收到申请材料之日起十日内」
-/
def check_4308aac2db1e_23 := remaining .day 10
theorem rule_4308aac2db1e_23 (used : Nat) :
    (∃ r : Int, check_4308aac2db1e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4308aac2db1e_23 .day 9, check_4308aac2db1e_23 .day 10, check_4308aac2db1e_23 .day 11, check_4308aac2db1e_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第三十八条　有下列情形之一的，市容环境卫生主管部门可以对违法贮存、收运、利用、消纳处置的建筑垃圾及其设施、设备、场所、工具、物品依法予以查封、扣押：
（一）可能造成证据灭失、被隐匿或者非法转移的；
（二）造成或者可能造成严重环境污染的。
任一情形 · 「有下列情形之一的，市容环境卫生主管部门可以对违法贮存、收运、利用、消纳处置的建筑垃圾及其设施、设备、场所、工具、物品依法予以查封、扣押：」
-/
def check_4308aac2db1e_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_4308aac2db1e_38 (x1 x2 : Bool) :
    check_4308aac2db1e_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_4308aac2db1e_38]
example : (check_4308aac2db1e_38 false false, check_4308aac2db1e_38 false true, check_4308aac2db1e_38 true false) =
    (false, true, true) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第四十五条　违反本条例第七条第一款规定，随意倾倒、抛撒或者堆放建筑垃圾的，由市容环境卫生主管部门责令改正，恢复原状，没收违法所得，对施工、运输等处置建筑垃圾的单位处十万元以上一百万元以下罚款；对其他单位处一万元以上十万元以下罚款；对个人处二百元以上二千元以下罚款。法律、法规另有规定的，从其规定。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_4308aac2db1e_45 := inBand 10000000 100000000
theorem rule_4308aac2db1e_45 (fen : Nat) :
    check_4308aac2db1e_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4308aac2db1e_45 9999999, check_4308aac2db1e_45 10000000, check_4308aac2db1e_45 100000000, check_4308aac2db1e_45 100000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第四十六条　违反本条例第九条第四款规定，擅自设置建筑垃圾消纳、中转场所的，由市容环境卫生主管部门责令限期清除建筑垃圾以及相关设施设备、恢复原状，给予警告，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。逾期不恢复已经或者将要造成环境污染结果的，可以依法代为履行，所需费用由违法行为人承担。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4308aac2db1e_46 := inBand 1000000 10000000
theorem rule_4308aac2db1e_46 (fen : Nat) :
    check_4308aac2db1e_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4308aac2db1e_46 999999, check_4308aac2db1e_46 1000000, check_4308aac2db1e_46 10000000, check_4308aac2db1e_46 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第四十七条　违反本条例第十二条第二款规定，施工单位和经营管理单位未设置符合规定的视频监控、号牌识别、车货称重检测等技术检测监控设备，或者未将技术检测监控设备接入建筑垃圾管理服务信息平台的，由市容环境卫生主管部门责令改正；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4308aac2db1e_47 := inBand 1000000 10000000
theorem rule_4308aac2db1e_47 (fen : Nat) :
    check_4308aac2db1e_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4308aac2db1e_47 999999, check_4308aac2db1e_47 1000000, check_4308aac2db1e_47 10000000, check_4308aac2db1e_47 10000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第四十八条　违反本条例第十七条第三款规定，施工单位未在施工现场显著位置公示经备案的建设工程垃圾处理方案主要内容的，由市容环境卫生主管部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4308aac2db1e_48 := inBand 200000 2000000
theorem rule_4308aac2db1e_48 (fen : Nat) :
    check_4308aac2db1e_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4308aac2db1e_48 199999, check_4308aac2db1e_48 200000, check_4308aac2db1e_48 2000000, check_4308aac2db1e_48 2000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第四十九条　违反本条例第二十条第二款规定，装修垃圾管理责任人未履行规定义务的，由市容环境卫生主管部门责令改正;拒不改正的，处五百元以上五千元以下罚款；情节严重的，处五千元以上三万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_4308aac2db1e_49 := inBand 50000 500000
theorem rule_4308aac2db1e_49 (fen : Nat) :
    check_4308aac2db1e_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_4308aac2db1e_49 49999, check_4308aac2db1e_49 50000, check_4308aac2db1e_49 500000, check_4308aac2db1e_49 500001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第五十条　违反本条例第二十一条第一款第二项、第三项规定,将装修垃圾混入生活垃圾暂存、收运，未将装修垃圾中的有害垃圾投放至有害垃圾收集容器或者未将装修垃圾分类装袋、捆绑并交由经依法核准的运输单位运送至资源化利用企业的，由市容环境卫生主管部门责令改正;情节严重的，对单位处一万元以上五万元以下罚款；对个人处二百元以上二千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_4308aac2db1e_50 := inBand 1000000 5000000
theorem rule_4308aac2db1e_50 (fen : Nat) :
    check_4308aac2db1e_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_4308aac2db1e_50 999999, check_4308aac2db1e_50 1000000, check_4308aac2db1e_50 5000000, check_4308aac2db1e_50 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第五十二条　违反本条例第二十五条第三款规定，装修垃圾运输单位未将相关信息登记的，由市容环境卫生主管部门责令改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4308aac2db1e_52 := inBand 100000 500000
theorem rule_4308aac2db1e_52 (fen : Nat) :
    check_4308aac2db1e_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4308aac2db1e_52 99999, check_4308aac2db1e_52 100000, check_4308aac2db1e_52 500000, check_4308aac2db1e_52 500001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第五十三条　违反本条例第二十六条规定的，依照下列规定予以处理：
（一）未按照规定开启车载装置设备，保持正常运行，并接入建筑垃圾管理服务信息平台的，由市容环境卫生主管部门责令改正；拒不改正的，处每车一千元以上五千元以下罚款；
（二）未按照核定时间、路线清运的，由公安机关交通管理部门责令改正，处一千元以上五千元以下罚款;情节严重的，处五千元以上五万元以下罚款；
（三）车辆未保持密闭，沿途滴漏、遗撒的，由公安机关交通管理、交通运输管理等部门依法处理；
（四）车轮带泥、车体挂泥上路行驶的，由市容环境卫生主管部门责令改正，处每车一千元罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4308aac2db1e_53 := inBand 500000 5000000
theorem rule_4308aac2db1e_53 (fen : Nat) :
    check_4308aac2db1e_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4308aac2db1e_53 499999, check_4308aac2db1e_53 500000, check_4308aac2db1e_53 5000000, check_4308aac2db1e_53 5000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第五十四条　违反本条例第二十七条、第三十二条第一项规定，施工单位和经营管理单位未按照规定使用视频监控、号牌识别、车货称重检测等技术检测监控设备，或者未将检测监控信息实时传输至建筑垃圾管理服务信息平台的，由市容环境卫生主管部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4308aac2db1e_54 := inBand 1000000 3000000
theorem rule_4308aac2db1e_54 (fen : Nat) :
    check_4308aac2db1e_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4308aac2db1e_54 999999, check_4308aac2db1e_54 1000000, check_4308aac2db1e_54 3000000, check_4308aac2db1e_54 3000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第五十五条　违反本条例第三十二条第二项规定，车船驳运码头和直接利用、消纳场所经营管理单位接收非建筑垃圾的其他固体废物的，由市容环境卫生主管部门责令改正，没收违法所得，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_4308aac2db1e_55 := inBand 500000 1000000
theorem rule_4308aac2db1e_55 (fen : Nat) :
    check_4308aac2db1e_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4308aac2db1e_55 499999, check_4308aac2db1e_55 500000, check_4308aac2db1e_55 1000000, check_4308aac2db1e_55 1000001) =
    (false, true, true, false) := by decide

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文
第五十八条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_4308aac2db1e_58 := reached 20220701
theorem rule_4308aac2db1e_58 (d : Nat) (h : check_4308aac2db1e_58 d) (later : Nat) (le : d ≤ later) :
    check_4308aac2db1e_58 later := reached_later h le
example : ¬ check_4308aac2db1e_58 20220630 ∧ check_4308aac2db1e_58 20220701 := by
  unfold check_4308aac2db1e_58 reached
  decide

end LocalLaw.Supplement
