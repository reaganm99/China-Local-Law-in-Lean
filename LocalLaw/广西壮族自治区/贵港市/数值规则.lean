import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文
第十七条　具有保护价值但尚未纳入保护名录的码头，面临被拆除、损毁、破坏等紧急情形的，县（市、区）文化旅游行政主管部门发现或者接到报告后，应当及时到现场进行查勘，可以采取先予保护措施，并在七日内提出处理意见。经核实不符合古码头确定条件的，应当自核定之日起二日内取消先予保护措施；符合古码头确定条件的，依照本条例规定认定为古码头。
期限余量 · 「自核定之日起二日内」
-/
def left_ff80818187c296200187f0934c5f7983 := remaining .day 2
theorem rule_ff80818187c296200187f0934c5f7983 (used : Nat) :
    (∃ r : Int, left_ff80818187c296200187f0934c5f7983 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff80818187c296200187f0934c5f7983 .day 1, left_ff80818187c296200187f0934c5f7983 .day 2, left_ff80818187c296200187f0934c5f7983 .day 3, left_ff80818187c296200187f0934c5f7983 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文
第四十五条　违反本条例第二十四条第一款规定，在建（构）筑物、公共设施、街道地面、桥梁和树木上张贴、刻画、涂写的，由城市市容和环境卫生行政主管部门责令清除，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff80808176f4de080176fa0f054e06d4 := inBand 5000 50000
theorem rule_ff80808176f4de080176fa0f054e06d4 (fen : Nat) :
    fine_ff80808176f4de080176fa0f054e06d4 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff80808176f4de080176fa0f054e06d4 4999, fine_ff80808176f4de080176fa0f054e06d4 5000, fine_ff80808176f4de080176fa0f054e06d4 50000, fine_ff80808176f4de080176fa0f054e06d4 50001) =
    (false, true, true, false) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文
第十三条　城市道路建设工程竣工验收合格后，建设单位应当自竣工验收合格之日起三十日内向城市道路行政主管部门办理移交手续。
城市道路建设工程办理移交时，应当具备下列条件：
（一）完成建设工程设计和合同约定的各项内容；
（二）施工机械设备、物料、工程临时围挡等全部撤离现场；
（三）工程竣工技术资料符合档案管理要求；
（四）法律、法规规定的其他条件。
期限余量 · 「自竣工验收合格之日起三十日内」
-/
def left_ff8080816f8ed853016f8f410ea40154 := remaining .day 30
theorem rule_ff8080816f8ed853016f8f410ea40154 (used : Nat) :
    (∃ r : Int, left_ff8080816f8ed853016f8f410ea40154 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816f8ed853016f8f410ea40154 .day 29, left_ff8080816f8ed853016f8f410ea40154 .day 30, left_ff8080816f8ed853016f8f410ea40154 .day 31, left_ff8080816f8ed853016f8f410ea40154 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文
第二十六条　违反本条例第十三条第一项规定的，由县级文物行政部门责令改正、恢复原貌，可以处一万元以上五万元以下罚款。
违反本条例第十三条第五项、第六项规定的，由县级文物行政部门责令赔偿损失，处二百元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5ba6200715a01638b2084a54ce4 := inBand 1000000 5000000
theorem rule_2c90e5ba6200715a01638b2084a54ce4 (fen : Nat) :
    fine_2c90e5ba6200715a01638b2084a54ce4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba6200715a01638b2084a54ce4 999999, fine_2c90e5ba6200715a01638b2084a54ce4 1000000, fine_2c90e5ba6200715a01638b2084a54ce4 5000000, fine_2c90e5ba6200715a01638b2084a54ce4 5000001) =
    (false, true, true, false) := by decide

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文
第三十四条　违反本条例第二十八条规定，未及时拆除临时设施，清理场地，恢复生态园景观、绿地、设施原状的，由园林行政主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081817e008c43017e03bf4723053a := inBand 50000 500000
theorem rule_ff8081817e008c43017e03bf4723053a (fen : Nat) :
    fine_ff8081817e008c43017e03bf4723053a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817e008c43017e03bf4723053a 49999, fine_ff8081817e008c43017e03bf4723053a 50000, fine_ff8081817e008c43017e03bf4723053a 500000, fine_ff8081817e008c43017e03bf4723053a 500001) =
    (false, true, true, false) := by decide

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文
第二十六条　因变更经营地点、注销或者被吊销营业执照等情形，招牌设置人不在原经营场所继续经营的，应当自情形发生之日起十日内拆除招牌，并恢复附着建（构）筑物原状。
期限余量 · 「自情形发生之日起十日内」
-/
def left_ff8081817f3b9178017f530e8f510b0f := remaining .day 10
theorem rule_ff8081817f3b9178017f530e8f510b0f (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f530e8f510b0f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817f3b9178017f530e8f510b0f .day 9, left_ff8081817f3b9178017f530e8f510b0f .day 10, left_ff8081817f3b9178017f530e8f510b0f .day 11, left_ff8081817f3b9178017f530e8f510b0f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文
第十八条　违反本条例第十四条规定，婚丧喜庆礼仪服务经营者为服务对象提供燃放烟花爆竹服务，造成违法燃放烟花爆竹事实的，由公安机关处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_2c90e5b96a292396016add6698460e9d := inBand 50000 100000
theorem rule_2c90e5b96a292396016add6698460e9d (fen : Nat) :
    fine_2c90e5b96a292396016add6698460e9d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_2c90e5b96a292396016add6698460e9d 49999, fine_2c90e5b96a292396016add6698460e9d 50000, fine_2c90e5b96a292396016add6698460e9d 100000, fine_2c90e5b96a292396016add6698460e9d 100001) =
    (false, true, true, false) := by decide

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文
第二十条　畜禽养殖专业户、散养户违反本条例第十条第二项至第四项规定，在风景名胜区的核心景区、自然保护区的核心区和缓冲区、城镇居民区、文化教育科学研究区等人口集中区从事畜禽养殖活动的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，对畜禽养殖专业户处三千元以上三万元以下的罚款，对畜禽养殖散养户处五百元以上五千元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_ff8081818c24e05b018ccd48f6a6799f := inBand 300000 3000000
theorem rule_ff8081818c24e05b018ccd48f6a6799f (fen : Nat) :
    fine_ff8081818c24e05b018ccd48f6a6799f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818c24e05b018ccd48f6a6799f 299999, fine_ff8081818c24e05b018ccd48f6a6799f 300000, fine_ff8081818c24e05b018ccd48f6a6799f 3000000, fine_ff8081818c24e05b018ccd48f6a6799f 3000001) =
    (false, true, true, false) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文
第三十四条　违反本条例第七条第二款规定，擅自移动、毁损界桩、界碑、公告牌等设施的，由县人民政府文化旅游主管部门责令改正、赔偿损失，并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181862ee2eb01863a56049d4ddb := inBand 10000 100000
theorem rule_ff808181862ee2eb01863a56049d4ddb (fen : Nat) :
    fine_ff808181862ee2eb01863a56049d4ddb fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181862ee2eb01863a56049d4ddb 9999, fine_ff808181862ee2eb01863a56049d4ddb 10000, fine_ff808181862ee2eb01863a56049d4ddb 100000, fine_ff808181862ee2eb01863a56049d4ddb 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
