import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文
第八条　本市推行企业开办全程网上办理。申请人可以通过“企业开办一窗通”网上服务平台申办营业执照、印章刻制、涉税办理、医保登记、社保登记、住房公积金登记、银行预约开户等业务。企业开办申请网上办理的，全部业务应当在一个工作日内办结。
市、县（市、区）人民政府及有关部门应当建立高效、便利的市场主体退出机制，畅通退出渠道，对符合条件的市场主体实行简易注销登记。
期限余量 · 「一个工作日内」
-/
def left_ff8081818c24df58018cafb6229f0880 := remaining .workday 1
theorem rule_ff8081818c24df58018cafb6229f0880 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018cafb6229f0880 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081818c24df58018cafb6229f0880 .workday 0, left_ff8081818c24df58018cafb6229f0880 .workday 1, left_ff8081818c24df58018cafb6229f0880 .workday 2, left_ff8081818c24df58018cafb6229f0880 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第九条　新建、改建、扩建工程需要接入供热管网的，建设单位应当在编制建设工程设计方案时就建设项目供热条件征求供热主管部门意见，在开工前向供热企业办理用热报装手续。
供热主管部门应当自受理之日起七个工作日内根据供热专项规划及其实施情况提出书面答复意见，明确工程是否具备供热条件。具备供热条件的，供热主管部门应当告知建设单位供热方式及供热企业，并提出供热分项设计技术要求。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_ff80808177e75f880177eca993e70794 := remaining .workday 7
theorem rule_ff80808177e75f880177eca993e70794 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880177eca993e70794 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808177e75f880177eca993e70794 .workday 6, left_ff80808177e75f880177eca993e70794 .workday 7, left_ff80808177e75f880177eca993e70794 .workday 8, left_ff80808177e75f880177eca993e70794 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第四十四条　违反本条例规定，冒用历史文化名城、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段称号的，由市、县（市、区）保护主管部门或者城市管理（综合行政执法）主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b0192c2660d293c24 := inBand 5000000 10000000
theorem rule_ff808181927f0e7b0192c2660d293c24 (fen : Nat) :
    fine_ff808181927f0e7b0192c2660d293c24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b0192c2660d293c24 4999999, fine_ff808181927f0e7b0192c2660d293c24 5000000, fine_ff808181927f0e7b0192c2660d293c24 10000000, fine_ff808181927f0e7b0192c2660d293c24 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文
第四十条　违反本条例规定，擅自占用城市绿地的,由城市绿化行政主管部门责令限期退还、恢复原状，并由城市绿化行政执法部门处一万元以上十万元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816fbc57c1017075beaefc7c0a := inBand 1000000 10000000
theorem rule_ff8080816fbc57c1017075beaefc7c0a (fen : Nat) :
    fine_ff8080816fbc57c1017075beaefc7c0a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c1017075beaefc7c0a 999999, fine_ff8080816fbc57c1017075beaefc7c0a 1000000, fine_ff8080816fbc57c1017075beaefc7c0a 10000000, fine_ff8080816fbc57c1017075beaefc7c0a 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文
第二十六条　违反本条例规定，城区内土地使用人或者管理人未对裸露地面依法采取扬尘防治措施的，由城市管理、住房城乡建设等部门按照职责分工责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a023ddc3c67ceb := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a023ddc3c67ceb (fen : Nat) :
    fine_ff8081819ff54a6401a023ddc3c67ceb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a023ddc3c67ceb 999999, fine_ff8081819ff54a6401a023ddc3c67ceb 1000000, fine_ff8081819ff54a6401a023ddc3c67ceb 10000000, fine_ff8081819ff54a6401a023ddc3c67ceb 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文
第四十二条　违反本条例第二十一条规定，擅自改变依法规划建设、配置的养老服务设施使用性质的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下罚款；情节严重的，处十万元以上三十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081819aedd759019b3573210a31c0 := inBand 5000000 10000000
theorem rule_ff8081819aedd759019b3573210a31c0 (fen : Nat) :
    fine_ff8081819aedd759019b3573210a31c0 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819aedd759019b3573210a31c0 4999999, fine_ff8081819aedd759019b3573210a31c0 5000000, fine_ff8081819aedd759019b3573210a31c0 10000000, fine_ff8081819aedd759019b3573210a31c0 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文
第二十三条　经营快递业务的企业违反本条例第十四条规定，在露天场地堆放快件或者直接着地处理快件的，由快递业主管部门责令改正，予以通报批评，并可处二百元以上二千元以下的罚款；情节严重的，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff808181869cda400186a1243f8c7421 := inBand 200000 500000
theorem rule_ff808181869cda400186a1243f8c7421 (fen : Nat) :
    fine_ff808181869cda400186a1243f8c7421 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181869cda400186a1243f8c7421 199999, fine_ff808181869cda400186a1243f8c7421 200000, fine_ff808181869cda400186a1243f8c7421 500000, fine_ff808181869cda400186a1243f8c7421 500001) =
    (false, true, true, false) := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第四十条　违反本条例第二十八条第一项规定，携犬出行不用犬绳（链）牵领，任由犬只乱窜，影响市容环境的，由城市管理部门或者综合行政执法部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
违反本条例第二十八条第二项规定的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。
违反本条例第二十八条第四项规定，不即时清理犬只排泄的粪便的，由城市管理部门或者综合行政执法部门责令改正；拒不改正的，处五十元以上一百元以下罚款。
违反本条例第二十八条第五项规定，不按照规定对犬只进行免疫的，由承担农业行政处罚的部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构等代为实施免疫接种，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a023e076a87cf1 := inBand 100000 500000
theorem rule_ff8081819ff54a6401a023e076a87cf1 (fen : Nat) :
    fine_ff8081819ff54a6401a023e076a87cf1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a023e076a87cf1 99999, fine_ff8081819ff54a6401a023e076a87cf1 100000, fine_ff8081819ff54a6401a023e076a87cf1 500000, fine_ff8081819ff54a6401a023e076a87cf1 500001) =
    (false, true, true, false) := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第三十六条　违反本条例规定，文物保护管理责任人无正当理由拒不与县（市、区）文化和旅游部门签订文物保护责任书或者不履行责任书规定义务的，由文化和旅游部门责令限期改正；逾期未改正的，处五千元以上两万元以下罚款；情节严重的，处两万元以上五万元以下罚款。
罚款区间 · 「两万元以上五万元以下罚款」
-/
def fine_ff8080816fbc57c10170761ff29a0117 := inBand 2000000 5000000
theorem rule_ff8080816fbc57c10170761ff29a0117 (fen : Nat) :
    fine_ff8080816fbc57c10170761ff29a0117 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8080816fbc57c10170761ff29a0117 1999999, fine_ff8080816fbc57c10170761ff29a0117 2000000, fine_ff8080816fbc57c10170761ff29a0117 5000000, fine_ff8080816fbc57c10170761ff29a0117 5000001) =
    (false, true, true, false) := by decide

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文
第三十条　违反本条例第十一条第三款规定，海洋工程建设项目未建成生态环境保护设施、生态环境保护设施未经验收或者经验收不合格即投入生产、使用的，由生态环境行政主管部门责令改正，处二十万元以上一百万元以下的罚款，拒不改正的，处一百万元以上二百万元以下的罚款；对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款；造成重大环境污染、生态破坏的，责令其停止生产、使用，或者报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「一百万元以上二百万元以下的罚款」
-/
def fine_ff8081819ff541ea01a023dfc8f36839 := inBand 100000000 200000000
theorem rule_ff8081819ff541ea01a023dfc8f36839 (fen : Nat) :
    fine_ff8081819ff541ea01a023dfc8f36839 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000 :=
  offset_iff 100000000 200000000 fen (by decide)
example : (fine_ff8081819ff541ea01a023dfc8f36839 99999999, fine_ff8081819ff541ea01a023dfc8f36839 100000000, fine_ff8081819ff541ea01a023dfc8f36839 200000000, fine_ff8081819ff541ea01a023dfc8f36839 200000001) =
    (false, true, true, false) := by decide

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文
第十五条　违反本条例规定，对未经许可举办焰火晚会或者焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816fbc57c101707625a64a0164 := inBand 1000000 3000000
theorem rule_ff8080816fbc57c101707625a64a0164 (fen : Nat) :
    fine_ff8080816fbc57c101707625a64a0164 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816fbc57c101707625a64a0164 999999, fine_ff8080816fbc57c101707625a64a0164 1000000, fine_ff8080816fbc57c101707625a64a0164 3000000, fine_ff8080816fbc57c101707625a64a0164 3000001) =
    (false, true, true, false) := by decide

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文
第十六条　违反本规定第九条规定，燃气经营者未按照规定建立并使用与燃气管理部门监管平台相适应的信息化管理系统的，由燃气管理部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80818199e72c4f019a103c6894272a := inBand 500000 2000000
theorem rule_ff80818199e72c4f019a103c6894272a (fen : Nat) :
    fine_ff80818199e72c4f019a103c6894272a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818199e72c4f019a103c6894272a 499999, fine_ff80818199e72c4f019a103c6894272a 500000, fine_ff80818199e72c4f019a103c6894272a 2000000, fine_ff80818199e72c4f019a103c6894272a 2000001) =
    (false, true, true, false) := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第六十六条　专项维修资金余额不足首期交纳额百分之三十的，业主应当及时续交。
专项维修资金续交方案和续交标准由业主共同决定。业主委员会、居民委员会负责组织续交。业主应当自收到续交通知之日起三十日内，将续交的专项维修资金存入专项维修资金专用账户。
业主逾期不续交专项维修资金的，业主委员会、居民委员会可以书面催告在合理期限内续交；合理期限届满仍不续交的，可以在物业服务区域显著位置公示。
期限余量 · 「自收到续交通知之日起三十日内」
-/
def left_ff8081817f214a63017f24dadc0e1fc2 := remaining .day 30
theorem rule_ff8081817f214a63017f24dadc0e1fc2 (used : Nat) :
    (∃ r : Int, left_ff8081817f214a63017f24dadc0e1fc2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817f214a63017f24dadc0e1fc2 .day 29, left_ff8081817f214a63017f24dadc0e1fc2 .day 30, left_ff8081817f214a63017f24dadc0e1fc2 .day 31, left_ff8081817f214a63017f24dadc0e1fc2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第三十四条　电梯检验检测机构应当自受理电梯使用单位的检验申请之日起十个工作日内实施现场检验。
期限余量 · 「自受理电梯使用单位的检验申请之日起十个工作日内」
-/
def left_ff8080816fbc57c10170761777e50097 := remaining .workday 10
theorem rule_ff8080816fbc57c10170761777e50097 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10170761777e50097 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080816fbc57c10170761777e50097 .workday 9, left_ff8080816fbc57c10170761777e50097 .workday 10, left_ff8080816fbc57c10170761777e50097 .workday 11, left_ff8080816fbc57c10170761777e50097 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文
第三十九条　违反本条例规定，定点经营单位未按照规定回收剧毒、高毒农药容器、包装物的，由市、县（市、区）农业农村主管部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816fbc57c101707619a30800c0 := inBand 1000000 10000000
theorem rule_ff8080816fbc57c101707619a30800c0 (fen : Nat) :
    fine_ff8080816fbc57c101707619a30800c0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c101707619a30800c0 999999, fine_ff8080816fbc57c101707619a30800c0 1000000, fine_ff8080816fbc57c101707619a30800c0 10000000, fine_ff8080816fbc57c101707619a30800c0 10000001) =
    (false, true, true, false) := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文
第三十二条　违反本条例规定，污损、破坏或者擅自设置、移动、拆除不可移动红色文化资源保护标志的，由市、县（市、区）文化和旅游行政主管部门或者退役军人工作主管部门按照职责规定给予警告，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff80818179faa362017a13eb50060bf6 := inBand 20000 200000
theorem rule_ff80818179faa362017a13eb50060bf6 (fen : Nat) :
    fine_ff80818179faa362017a13eb50060bf6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818179faa362017a13eb50060bf6 19999, fine_ff80818179faa362017a13eb50060bf6 20000, fine_ff80818179faa362017a13eb50060bf6 200000, fine_ff80818179faa362017a13eb50060bf6 200001) =
    (false, true, true, false) := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第六十条　违反本条例第十条第二项规定的，由公安机关交通管理部门责令恢复原状，并处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808181869cd6290186a124e87d5f5d := inBand 20000 50000
theorem rule_ff808181869cd6290186a124e87d5f5d (fen : Nat) :
    fine_ff808181869cd6290186a124e87d5f5d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808181869cd6290186a124e87d5f5d 19999, fine_ff808181869cd6290186a124e87d5f5d 20000, fine_ff808181869cd6290186a124e87d5f5d 50000, fine_ff808181869cd6290186a124e87d5f5d 50001) =
    (false, true, true, false) := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第十条　青州历史文化名城保护规划、历史文化街区保护规划应当自批准之日起十日内，在青州市人民政府网站或者主要新闻媒体上公布。
期限余量 · 「自批准之日起十日内」
-/
def left_ff8080816fbc57c101707622e0630140 := remaining .day 10
theorem rule_ff8080816fbc57c101707622e0630140 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c101707622e0630140 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816fbc57c101707622e0630140 .day 9, left_ff8080816fbc57c101707622e0630140 .day 10, left_ff8080816fbc57c101707622e0630140 .day 11, left_ff8080816fbc57c101707622e0630140 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
