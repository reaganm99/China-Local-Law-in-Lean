import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文
第二十八条　违反本条例第十七条第二项规定，损坏文物保护设施的，依法承担赔偿责任，文物主管部门可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081818ba420dc018bb1ba7b314ae5 := inBand 20000 200000
theorem rule_ff8081818ba420dc018bb1ba7b314ae5 (fen : Nat) :
    fine_ff8081818ba420dc018bb1ba7b314ae5 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081818ba420dc018bb1ba7b314ae5 19999, fine_ff8081818ba420dc018bb1ba7b314ae5 20000, fine_ff8081818ba420dc018bb1ba7b314ae5 200000, fine_ff8081818ba420dc018bb1ba7b314ae5 200001) =
    (false, true, true, false) := by decide

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文
第十条　传统村落所在地乡镇人民政府、街道办事处应当自传统村落名录公布之日起一年内，组织编制完成传统村落保护发展规划。
编制出的保护发展规划应当经村民会议或者村民代表会议审议同意，由乡镇人民政府、街道办事处进行公示，公示期不少于三十日。
保护发展规划报送审批前，应当按照有关规定报相关部门组织技术审查。
保护发展规划经批准后，传统村落所在地县（市）、区人民政府应当自批准之日起二十日内向社会公布。
期限余量 · 「自批准之日起二十日内」
-/
def left_ff80818199e72aa4019a6b52ea8762fa := remaining .day 20
theorem rule_ff80818199e72aa4019a6b52ea8762fa (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a6b52ea8762fa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818199e72aa4019a6b52ea8762fa .day 19, left_ff80818199e72aa4019a6b52ea8762fa .day 20, left_ff80818199e72aa4019a6b52ea8762fa .day 21, left_ff80818199e72aa4019a6b52ea8762fa .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文
第四十四条　违反本条例第三十二条第二款规定的，由环境卫生行政主管部门处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff541ea01a0804fb1a31ace := inBand 1000000 3000000
theorem rule_ff8081819ff541ea01a0804fb1a31ace (fen : Nat) :
    fine_ff8081819ff541ea01a0804fb1a31ace fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0804fb1a31ace 999999, fine_ff8081819ff541ea01a0804fb1a31ace 1000000, fine_ff8081819ff541ea01a0804fb1a31ace 3000000, fine_ff8081819ff541ea01a0804fb1a31ace 3000001) =
    (false, true, true, false) := by decide

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文
第四十六条　违反本条例第三十三条第二款规定的，由城市管理部门责令改正，处五百元以上五千元以下罚款；对路面造成污染的，由城市管理部门责令违法行为人及时清除或者组织作业单位清除，清除费用由违法行为人承担。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a0804ee9fb1ac5 := inBand 50000 500000
theorem rule_ff8081819ff541ea01a0804ee9fb1ac5 (fen : Nat) :
    fine_ff8081819ff541ea01a0804ee9fb1ac5 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a0804ee9fb1ac5 49999, fine_ff8081819ff541ea01a0804ee9fb1ac5 50000, fine_ff8081819ff541ea01a0804ee9fb1ac5 500000, fine_ff8081819ff541ea01a0804ee9fb1ac5 500001) =
    (false, true, true, false) := by decide

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文
第三十一条　违反本条例第十七条第二款规定的，由县级以上人民政府自然资源主管部门责令停止违法行为，限期恢复原状；情节严重的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081817d4c44ae017d509beb270c7b := inBand 200000 1000000
theorem rule_ff8081817d4c44ae017d509beb270c7b (fen : Nat) :
    fine_ff8081817d4c44ae017d509beb270c7b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817d4c44ae017d509beb270c7b 199999, fine_ff8081817d4c44ae017d509beb270c7b 200000, fine_ff8081817d4c44ae017d509beb270c7b 1000000, fine_ff8081817d4c44ae017d509beb270c7b 1000001) =
    (false, true, true, false) := by decide

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文
第四十条　违反本条例第三十条第二款规定，共享交通工具运营企业未落实车辆停放管理责任，造成乱停乱放问题严重的，由公安机关交通管理部门和城市管理部门根据职责，责令其限期整改，逾期不整改的，对运营企业处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a0804181b21a1a := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a0804181b21a1a (fen : Nat) :
    fine_ff8081819ff541ea01a0804181b21a1a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0804181b21a1a 199999, fine_ff8081819ff541ea01a0804181b21a1a 200000, fine_ff8081819ff541ea01a0804181b21a1a 1000000, fine_ff8081819ff541ea01a0804181b21a1a 1000001) =
    (false, true, true, false) := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第十五条　首次在本市从事电梯检验、检测、维护保养的单位应当在开展业务前向市级特种设备监督管理部门告知单位名称、办公地点、联系方式、资质资格、持证人员等信息；上述信息发生变更的，应当自变更之日起十日内告知市级特种设备监督管理部门。
期限余量 · 「自变更之日起十日内」
-/
def left_ff8081819150458d019197fd460c2a5b := remaining .day 10
theorem rule_ff8081819150458d019197fd460c2a5b (used : Nat) :
    (∃ r : Int, left_ff8081819150458d019197fd460c2a5b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150458d019197fd460c2a5b .day 9, left_ff8081819150458d019197fd460c2a5b .day 10, left_ff8081819150458d019197fd460c2a5b .day 11, left_ff8081819150458d019197fd460c2a5b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文
第三十二条　违反本条例第十五条规定的，由县级以上林业行政主管部门责令其停止违法行为、限期恢复原状，并处以五百元以上二万元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a0805036c30e6b := inBand 50000 2000000
theorem rule_ff8081819ff54ab801a0805036c30e6b (fen : Nat) :
    fine_ff8081819ff54ab801a0805036c30e6b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0805036c30e6b 49999, fine_ff8081819ff54ab801a0805036c30e6b 50000, fine_ff8081819ff54ab801a0805036c30e6b 2000000, fine_ff8081819ff54ab801a0805036c30e6b 2000001) =
    (false, true, true, false) := by decide

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文
第三十条　违反本条例第二十条第三款规定，擅自设置、移动、涂污、损毁红色资源纪念标识或者保护标识的，由县级以上人民政府文化广电和旅游主管部门给予警告，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181842c261c0184ec4d1d3f5a5f := inBand 10000 50000
theorem rule_ff808181842c261c0184ec4d1d3f5a5f (fen : Nat) :
    fine_ff808181842c261c0184ec4d1d3f5a5f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181842c261c0184ec4d1d3f5a5f 9999, fine_ff808181842c261c0184ec4d1d3f5a5f 10000, fine_ff808181842c261c0184ec4d1d3f5a5f 50000, fine_ff808181842c261c0184ec4d1d3f5a5f 50001) =
    (false, true, true, false) := by decide

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文
第二十二条　违反本条例第十一条第一项规定的，除可以依照有关法律、法规规定给予处罚的以外，由小秦岭保护区管理机构责令停止违法行为，没收违法所得，限期恢复原状或者采取其他补救措施；对小秦岭保护区造成破坏的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54ab801a080509e080e6c := inBand 100000 1000000
theorem rule_ff8081819ff54ab801a080509e080e6c (fen : Nat) :
    fine_ff8081819ff54ab801a080509e080e6c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a080509e080e6c 99999, fine_ff8081819ff54ab801a080509e080e6c 100000, fine_ff8081819ff54ab801a080509e080e6c 1000000, fine_ff8081819ff54ab801a080509e080e6c 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
