import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文
第十条　各级人民政府及有关部门应当实行“企业开办一件事”集成办理、一网通办。除依法需要实质审查、前置许可外，申请材料齐全，符合法定形式的，开办企业应当在一个工作日内办结。
涉企经营许可事项纳入清单管理，按照规定推进“照后减证”和简化审批。
推行商事主体登记确认制，在名称、住所、经营范围登记等环节，构建“自主申报+信用承诺+智能确认”登记体系。
推进企业注销一网服务、市场主体登记信息变更“一次办”。
期限余量 · 「一个工作日内」
-/
def left_ff80818188d322d50188dcfeb47d3469 := remaining .workday 1
theorem rule_ff80818188d322d50188dcfeb47d3469 (used : Nat) :
    (∃ r : Int, left_ff80818188d322d50188dcfeb47d3469 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff80818188d322d50188dcfeb47d3469 .workday 0, left_ff80818188d322d50188dcfeb47d3469 .workday 1, left_ff80818188d322d50188dcfeb47d3469 .workday 2, left_ff80818188d322d50188dcfeb47d3469 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文
第二十四条　法规经市人民代表大会或者常务委员会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161282bd34c6edd := remaining .day 15
theorem rule_4028abcc612777930161282bd34c6edd (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282bd34c6edd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282bd34c6edd .day 14, left_4028abcc612777930161282bd34c6edd .day 15, left_4028abcc612777930161282bd34c6edd .day 16, left_4028abcc612777930161282bd34c6edd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文
第十三条　公安机关应当自收到养犬登记申请材料之日起五个工作日内完成审核。符合条件的，予以登记并对犬只植入电子标识，核发养犬登记证、犬牌；不符合条件的，不予登记并书面说明理由。
期限余量 · 「自收到养犬登记申请材料之日起五个工作日内」
-/
def left_ff808181844230ec01844fb4bb4b31f6 := remaining .workday 5
theorem rule_ff808181844230ec01844fb4bb4b31f6 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01844fb4bb4b31f6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181844230ec01844fb4bb4b31f6 .workday 4, left_ff808181844230ec01844fb4bb4b31f6 .workday 5, left_ff808181844230ec01844fb4bb4b31f6 .workday 6, left_ff808181844230ec01844fb4bb4b31f6 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文
第四十条　违反本条例第二十三条第一款规定，违规占用公共停车位的，由城市管理部门责令改正，拒不改正的，处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_2c90e5ba6e2138c7016e24e754a60073 := inBand 2000 20000
theorem rule_2c90e5ba6e2138c7016e24e754a60073 (fen : Nat) :
    fine_2c90e5ba6e2138c7016e24e754a60073 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_2c90e5ba6e2138c7016e24e754a60073 1999, fine_2c90e5ba6e2138c7016e24e754a60073 2000, fine_2c90e5ba6e2138c7016e24e754a60073 20000, fine_2c90e5ba6e2138c7016e24e754a60073 20001) =
    (false, true, true, false) := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文
第三十一条　违反本条例第十三条第三款规定，损毁、擅自移动保护标志、保护界桩的，由文物主管部门责令改正、恢复原状、赔偿损失，给予警告，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181813cac0801814c3fec3a540f := inBand 5000 20000
theorem rule_ff808181813cac0801814c3fec3a540f (fen : Nat) :
    fine_ff808181813cac0801814c3fec3a540f fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181813cac0801814c3fec3a540f 4999, fine_ff808181813cac0801814c3fec3a540f 5000, fine_ff808181813cac0801814c3fec3a540f 20000, fine_ff808181813cac0801814c3fec3a540f 20001) =
    (false, true, true, false) := by decide

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文
第十七条　违反本规定第十三条第二款规定，擅自在公共停车泊位、未取得所有权或者专属使用权的停车泊位设置固定或者可移动障碍物妨碍机动车停放和通行的，由城市管理部门责令行为人改正；拒不改正的，处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff80818199e72aa40199f0eef1a920a8 := inBand 2000 20000
theorem rule_ff80818199e72aa40199f0eef1a920a8 (fen : Nat) :
    fine_ff80818199e72aa40199f0eef1a920a8 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff80818199e72aa40199f0eef1a920a8 1999, fine_ff80818199e72aa40199f0eef1a920a8 2000, fine_ff80818199e72aa40199f0eef1a920a8 20000, fine_ff80818199e72aa40199f0eef1a920a8 20001) =
    (false, true, true, false) := by decide

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文
第十四条　违反本条例第四条、第五条规定，在禁止燃放烟花爆竹区域、场所、时段燃放烟花爆竹的，由公安部门责令停止燃放，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5ba67fb093a01681bcfa7e90277 := inBand 10000 50000
theorem rule_2c90e5ba67fb093a01681bcfa7e90277 (fen : Nat) :
    fine_2c90e5ba67fb093a01681bcfa7e90277 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5ba67fb093a01681bcfa7e90277 9999, fine_2c90e5ba67fb093a01681bcfa7e90277 10000, fine_2c90e5ba67fb093a01681bcfa7e90277 50000, fine_2c90e5ba67fb093a01681bcfa7e90277 50001) =
    (false, true, true, false) := by decide

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文
第三十七条　违反本条例第二十一条规定，未按照规定配置生活垃圾分类收集容器的，或者将分类过的生活垃圾混合驳运的，由城市管理行政执法部门责令立即改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a08a2c183d4d2e := inBand 100000 500000
theorem rule_ff8081819ff54ab801a08a2c183d4d2e (fen : Nat) :
    fine_ff8081819ff54ab801a08a2c183d4d2e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a2c183d4d2e 99999, fine_ff8081819ff54ab801a08a2c183d4d2e 100000, fine_ff8081819ff54ab801a08a2c183d4d2e 500000, fine_ff8081819ff54ab801a08a2c183d4d2e 500001) =
    (false, true, true, false) := by decide

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文
第三十一条　违反本条例第十九条第五项规定，未经风景区管委会审核，在风景名胜区内拓印碑刻、石刻的，由风景区管委会责令停止违法行为，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5bb6a291f86016a66e9b5c6063d := inBand 5000 20000
theorem rule_2c90e5bb6a291f86016a66e9b5c6063d (fen : Nat) :
    fine_2c90e5bb6a291f86016a66e9b5c6063d fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5bb6a291f86016a66e9b5c6063d 4999, fine_2c90e5bb6a291f86016a66e9b5c6063d 5000, fine_2c90e5bb6a291f86016a66e9b5c6063d 20000, fine_2c90e5bb6a291f86016a66e9b5c6063d 20001) =
    (false, true, true, false) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文
第三十四条　违反本条例第二十二条规定，院前医疗急救人员未按照规定转送患者的，由卫生健康管理部门对其所在单位给予警告；造成严重后果的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081818f19d612018f5200616370c9 := inBand 2000000 5000000
theorem rule_ff8081818f19d612018f5200616370c9 (fen : Nat) :
    fine_ff8081818f19d612018f5200616370c9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081818f19d612018f5200616370c9 1999999, fine_ff8081818f19d612018f5200616370c9 2000000, fine_ff8081818f19d612018f5200616370c9 5000000, fine_ff8081818f19d612018f5200616370c9 5000001) =
    (false, true, true, false) := by decide

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文
第十条　代表性项目的认定，实行专家评审制度。市人民政府文化主管部门应当建立由较高学术水平专家组成的代表性项目评审专家库。专家库资源由各级文化主管部门共享。
文化主管部门应当组织专家评审小组和专家评审委员会，专家评审小组负责对申请、建议或者推荐列入代表性项目名录的项目进行初评，专家评审委员会负责对初评意见进行审议。
文化主管部门应当将经专家评审委员会评审通过、拟列入本级代表性项目名录的项目予以公示。公示时间不得少于二十日。公示期间，公民、法人或者其他组织可以提出异议。本级人民政府文化主管部门经过调查，认为异议成立的，应当组织专家进行复审；认为异议不成立的，应当自收到异议之日起二十日内书面告知异议人并说明理由。
文化主管部门根据专家评审委员会的审议意见和公示情况，拟定本级代表性项目名录，报本级人民政府批准、公布。代表性项目名录公布后，报上一级人民政府文化主管部门备案。
期限余量 · 「自收到异议之日起二十日内」
-/
def left_4028abcc612777930161282bd9146ee2 := remaining .day 20
theorem rule_4028abcc612777930161282bd9146ee2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282bd9146ee2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161282bd9146ee2 .day 19, left_4028abcc612777930161282bd9146ee2 .day 20, left_4028abcc612777930161282bd9146ee2 .day 21, left_4028abcc612777930161282bd9146ee2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
