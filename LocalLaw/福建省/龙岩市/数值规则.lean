import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文
第五十六条　违反本条例规定，违规搭建生产管理用房和畜禽养殖棚圈的，由乡镇人民政府、街道办事处或者其他依法行使监督管理权的部门责令限期拆除，逾期不拆除的，依法强制拆除，并处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff808181a1440bbc01a19b7cbb410bcc := inBand 50000 300000
theorem rule_ff808181a1440bbc01a19b7cbb410bcc (fen : Nat) :
    fine_ff808181a1440bbc01a19b7cbb410bcc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff808181a1440bbc01a19b7cbb410bcc 49999, fine_ff808181a1440bbc01a19b7cbb410bcc 50000, fine_ff808181a1440bbc01a19b7cbb410bcc 300000, fine_ff808181a1440bbc01a19b7cbb410bcc 300001) =
    (false, true, true, false) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文
第三十九条　违反本条例第十九条规定，建设单位未公示绿地平面图或者公示的绿地平面图不符合要求的，由城市绿化主管部门责令限期改正;逾期未改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8080816eea6bee016f0e771473672e := inBand 200000 1000000
theorem rule_ff8080816eea6bee016f0e771473672e (fen : Nat) :
    fine_ff8080816eea6bee016f0e771473672e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8080816eea6bee016f0e771473672e 199999, fine_ff8080816eea6bee016f0e771473672e 200000, fine_ff8080816eea6bee016f0e771473672e 1000000, fine_ff8080816eea6bee016f0e771473672e 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文
第二十五条　违反本条例第十一条第一款规定，擅自在奇和洞遗址保护范围内进行工程建设或者爆破、钻探、挖掘等作业，尚不构成犯罪的，由文化和旅游（文物）主管部门责令立即停止违法行为，并限期改正；拒不改正或者造成严重后果的，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081817d283644017d370f5df33a0a := inBand 10000000 50000000
theorem rule_ff8081817d283644017d370f5df33a0a (fen : Nat) :
    fine_ff8081817d283644017d370f5df33a0a fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081817d283644017d370f5df33a0a 9999999, fine_ff8081817d283644017d370f5df33a0a 10000000, fine_ff8081817d283644017d370f5df33a0a 50000000, fine_ff8081817d283644017d370f5df33a0a 50000001) =
    (false, true, true, false) := by decide

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文
第三十九条　违反本条例规定，以歪曲、贬损等方式开发利用客家文化资源的，由县级以上文化主管部门给予警告，责令停止违法行为、限期消除影响；拒不改正或者造成严重后果的，对单位处二万元以上十万元以下罚款，对个人处五千元以上二万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181844232f701852a0668da6cfa := inBand 2000000 10000000
theorem rule_ff808181844232f701852a0668da6cfa (fen : Nat) :
    fine_ff808181844232f701852a0668da6cfa fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181844232f701852a0668da6cfa 1999999, fine_ff808181844232f701852a0668da6cfa 2000000, fine_ff808181844232f701852a0668da6cfa 10000000, fine_ff808181844232f701852a0668da6cfa 10000001) =
    (false, true, true, false) := by decide

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文
第十六条　申请大型户外广告设置许可的，应当向城市管理主管部门提交申请表、安全承诺书以及其他有关材料。
城市管理主管部门应当自受理之日起十个工作日内进行审查，对符合设置要求的，作出行政许可决定并核发户外广告设置许可证；对不符合设置要求的，不予许可，并书面说明理由。
涉及历史文化名城、历史文化街区、历史建筑和传统风貌建筑保护的，城市管理主管部门在批准前应当征求文化和旅游、历史文化名城保护管理机构等有关主管部门的意见。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff808181927f0e7b0192b85e36051e51 := remaining .workday 10
theorem rule_ff808181927f0e7b0192b85e36051e51 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192b85e36051e51 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f0e7b0192b85e36051e51 .workday 9, left_ff808181927f0e7b0192b85e36051e51 .workday 10, left_ff808181927f0e7b0192b85e36051e51 .workday 11, left_ff808181927f0e7b0192b85e36051e51 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文
第四十三条　个人在禁止吸烟的室内公共场所、公共电梯间以及市、县（市、区）人民政府划定的禁止吸烟区域，吸烟或者携带正在燃烧的烟草制品的，由卫生健康主管部门或者市人民政府确定的主管部门责令改正，可以处五十元罚款；拒不改正的，处以二百元罚款。
前款规定的公共场所的经营管理单位未设置明显的禁止吸烟标志和举报投诉电话号码标识，或者对违反规定的吸烟行为不予劝阻、制止，未向有关行政主管部门报告的，由当地卫生健康主管部门或者市人民政府确定的主管部门予以警告，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181a144173201a19b7785174df1 := inBand 50000 200000
theorem rule_ff808181a144173201a19b7785174df1 (fen : Nat) :
    fine_ff808181a144173201a19b7785174df1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a144173201a19b7785174df1 49999, fine_ff808181a144173201a19b7785174df1 50000, fine_ff808181a144173201a19b7785174df1 200000, fine_ff808181a144173201a19b7785174df1 200001) =
    (false, true, true, false) := by decide

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文
第四十九条　违反本条例第二十条第二款规定，依照《中华人民共和国生态环境法典》处罚。
违反本条例第二十条第三款规定，新建、改建、扩建生活垃圾填埋场的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff808181a1440cda01a19b7e91850b06 := inBand 10000000 100000000
theorem rule_ff808181a1440cda01a19b7e91850b06 (fen : Nat) :
    fine_ff808181a1440cda01a19b7e91850b06 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a1440cda01a19b7e91850b06 9999999, fine_ff808181a1440cda01a19b7e91850b06 10000000, fine_ff808181a1440cda01a19b7e91850b06 100000000, fine_ff808181a1440cda01a19b7e91850b06 100000001) =
    (false, true, true, false) := by decide

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文
第二十七条　未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181a1440cda01a19b7fc5150b0d := inBand 1000000 5000000
theorem rule_ff808181a1440cda01a19b7fc5150b0d (fen : Nat) :
    fine_ff808181a1440cda01a19b7fc5150b0d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1440cda01a19b7fc5150b0d 999999, fine_ff808181a1440cda01a19b7fc5150b0d 1000000, fine_ff808181a1440cda01a19b7fc5150b0d 5000000, fine_ff808181a1440cda01a19b7fc5150b0d 5000001) =
    (false, true, true, false) := by decide

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文
第十五条　申请电动自行车登记的，应当自所购车辆交付之日起三十日内向公安机关交通管理部门申请登记。
在申请登记期限内，驾驶人可以持购车发票或者其他合法来源凭证上道路行驶。
期限余量 · 「自所购车辆交付之日起三十日内」
-/
def left_ff808181927f09310192b8526dfe3859 := remaining .day 30
theorem rule_ff808181927f09310192b8526dfe3859 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310192b8526dfe3859 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f09310192b8526dfe3859 .day 29, left_ff808181927f09310192b8526dfe3859 .day 30, left_ff808181927f09310192b8526dfe3859 .day 31, left_ff808181927f09310192b8526dfe3859 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文
第三十七条　违反本条例规定，擅自设置、移动或者涂改、损毁红色文化遗存保护标志的，由县级文化（文物）主管部门给予警告，责令限期改正；逾期不改正的，对单位处五千元以上二万元以下的罚款，对个人处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_4028abcc612777930161282cf74f701e := inBand 500000 2000000
theorem rule_4028abcc612777930161282cf74f701e (fen : Nat) :
    fine_4028abcc612777930161282cf74f701e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc612777930161282cf74f701e 499999, fine_4028abcc612777930161282cf74f701e 500000, fine_4028abcc612777930161282cf74f701e 2000000, fine_4028abcc612777930161282cf74f701e 2000001) =
    (false, true, true, false) := by decide

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文
第十五条　历史文化名城保护规划、历史文化街区保护规划应当自批准之日起三十日内，在政府网站或者本县主要新闻媒体上公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff80808175265dd401757278f3954077 := remaining .day 30
theorem rule_ff80808175265dd401757278f3954077 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401757278f3954077 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd401757278f3954077 .day 29, left_ff80808175265dd401757278f3954077 .day 30, left_ff80808175265dd401757278f3954077 .day 31, left_ff80808175265dd401757278f3954077 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文
第四十二条　违反本条例规定，在崩塌、滑坡危险区、泥石流易发区和法律、法规禁止的其他区域，从事与治理工程无关的挖砂、取土、采石、挖土洗砂和其他可能造成水土流失的活动的，由水行政主管部门责令停止违法行为，没收违法所得，对个人并处一千元以上一万元以下的罚款，对单位并处二万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808081736ba7420174250103387176 := inBand 100000 1000000
theorem rule_ff808081736ba7420174250103387176 (fen : Nat) :
    fine_ff808081736ba7420174250103387176 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081736ba7420174250103387176 99999, fine_ff808081736ba7420174250103387176 100000, fine_ff808081736ba7420174250103387176 1000000, fine_ff808081736ba7420174250103387176 1000001) =
    (false, true, true, false) := by decide

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文
第三十六条　违反本条例规定，在饮用水水源保护区、准保护区内种植会引起土壤退化、污染地表水的速生树种的，由林业主管部门责令停止违法行为，采取补救措施，并按面积每亩处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181a1440bbc01a19b78f5c30bbc := inBand 1000000 3000000
theorem rule_ff808181a1440bbc01a19b78f5c30bbc (fen : Nat) :
    fine_ff808181a1440bbc01a19b78f5c30bbc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181a1440bbc01a19b78f5c30bbc 999999, fine_ff808181a1440bbc01a19b78f5c30bbc 1000000, fine_ff808181a1440bbc01a19b78f5c30bbc 3000000, fine_ff808181a1440bbc01a19b78f5c30bbc 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
