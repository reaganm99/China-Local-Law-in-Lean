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

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文
第六十五条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_655c23a0381a_65 := reached 20201101
theorem rule_655c23a0381a_65 (d : Nat) (h : check_655c23a0381a_65 d) (later : Nat) (le : d ≤ later) :
    check_655c23a0381a_65 later := reached_later h le
example : ¬ check_655c23a0381a_65 20201031 ∧ check_655c23a0381a_65 20201101 := by
  unfold check_655c23a0381a_65 reached
  decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第五十七条　违反本条例第十五条第一款规定，塞罕坝机械林场以及周边区域有关单位或者个人拒绝接受森林草原防火监督检查或者接到森林草原火灾隐患整改通知书逾期不消除火灾隐患的，由林业和草原主管部门责令改正，给予警告，对个人处一千元以上二千元以下罚款，对单位处五千元以上一万元以下罚款。
违反本条例第三十六条第三款规定，拒不配合防火检查站、防火检查点防火检查的，由林业和草原主管部门责令改正，给予警告；拒不改正的，对个人处五百元以上二千元以下罚款，对单位处二千元以上五千元以下罚款。
违反本条例第四十二条规定，供电企业、风电企业、用电单位和个人未采取相应措施消除火灾隐患的，由林业和草原主管部门责令改正，给予警告，对个人处一千元以上二千元以下罚款，对单位处一万元以上二万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_53829ec33b70_57 := inBand 500000 1000000
theorem rule_53829ec33b70_57 (fen : Nat) :
    check_53829ec33b70_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_53829ec33b70_57 499999, check_53829ec33b70_57 500000, check_53829ec33b70_57 1000000, check_53829ec33b70_57 1000001) =
    (false, true, true, false) := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第五十八条　违反本条例第十八条、第四十八条、第五十条规定，各经营单位和个人有下列行为之一，未履行森林防火责任的，由林业和草原主管部门责令改正，对个人处二千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款；未履行草原防火责任的，由林业和草原主管部门责令改正，对个人处二千元以上五千元以下罚款，对单位处五千元以上二万元以下罚款：
（一）未就防灭火工作建立防灭火责任制、划定责任区、确定责任人、配备防火设施和设备的；
（二）未制定防火安全制度、建立防火组织、确定防火责任人和责任区、配备防火设施和器材、开展安全教育和安全隐患排查的；
（三）未安装火源火种探测设备、进行防火检查的，未清查阻止携带火源火种和易燃易爆物品人员进入景区景点的。
违反本条例第四十七条第一款规定，向游客售卖或者提供火源火种的，由林业和草原主管部门或者县级以上人民政府确定的有关部门责令改正，对个人处二千元以上三千元以下罚款，对单位处二万元以上五万元以下罚款；向游客售卖或者提供烟花爆竹的，依照有关法律法规给予处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_53829ec33b70_58 := inBand 1000000 5000000
theorem rule_53829ec33b70_58 (fen : Nat) :
    check_53829ec33b70_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53829ec33b70_58 999999, check_53829ec33b70_58 1000000, check_53829ec33b70_58 5000000, check_53829ec33b70_58 5000001) =
    (false, true, true, false) := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第六十条　违反本条例第三十一条、第四十六条第二款规定,在塞罕坝机械林场以及周边区域防火区野外用火，或者在禁止旅游区之外的区域开展影响森林草原防火安全的游乐活动的,由林业和草原主管部门责令停止违法行为,给予警告并处罚款，涉及森林防火的,对个人处二千元以上三千元以下罚款,对单位处二万元以上五万元以下罚款;涉及草原防火的,对个人处三千元以上五千元以下罚款,对单位处一万元以上二万元以下罚款。
罚款区间 · 「二千元以上三千元以下罚款」
-/
def check_53829ec33b70_60 := inBand 200000 300000
theorem rule_53829ec33b70_60 (fen : Nat) :
    check_53829ec33b70_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 100000 :=
  offset_iff 200000 300000 fen (by decide)
example : (check_53829ec33b70_60 199999, check_53829ec33b70_60 200000, check_53829ec33b70_60 300000, check_53829ec33b70_60 300001) =
    (false, true, true, false) := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第六十一条　违反本条例第三十三条、第四十九条第一款规定,未在醒目位置、防火重点部位以及各类商业网点设置防火警示宣传标志、语音广播喇叭等宣传设施的,由林业和草原主管部门责令改正,给予警告,对个人处五百元以上二千元以下罚款，对单位处三千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_53829ec33b70_61 := inBand 50000 200000
theorem rule_53829ec33b70_61 (fen : Nat) :
    check_53829ec33b70_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_53829ec33b70_61 49999, check_53829ec33b70_61 50000, check_53829ec33b70_61 200000, check_53829ec33b70_61 200001) =
    (false, true, true, false) := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第六十二条　违反本条例第三十五条第一款规定,进入森林防火区的机动车辆未安装森林防火装置、配备灭火器材的,由林业和草原主管部门责令改正,给予警告,对个人处一千元以上二千元以下罚款,对单位处三千元以上五千元以下罚款。
在草原上行驶的机动车辆未安装防火装置或者存在火灾隐患的，由林业和草原主管部门责令停止违法行为，采取防火措施，消除火灾隐患，并对有关责任人员处五百元以上二千元以下罚款，对有关责任单位处五千元以上二万元以下罚款；拒不采取防火措施、消除火灾隐患的，由林业和草原主管部门代为采取防火措施、消除火灾隐患，所需费用由违法单位或者个人承担。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_53829ec33b70_62 := inBand 100000 200000
theorem rule_53829ec33b70_62 (fen : Nat) :
    check_53829ec33b70_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_53829ec33b70_62 99999, check_53829ec33b70_62 100000, check_53829ec33b70_62 200000, check_53829ec33b70_62 200001) =
    (false, true, true, false) := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第六十三条　违反本条例第三十五条第二款规定，不遵守防火安全操作规程或者对野外作业的机械设备未加装防灭火装置、配备灭火器材的，由林业和草原主管部门责令停止违法行为，采取防火措施，消除火灾隐患，并对有关责任人员处五百元以上二千元以下罚款，对有关责任单位处五千元以上二万元以下罚款；拒不采取防火措施、消除火灾隐患的，由林业和草原主管部门代为采取防火措施、消除火灾隐患，所需费用由违法单位或者个人承担。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_53829ec33b70_63 := inBand 50000 200000
theorem rule_53829ec33b70_63 (fen : Nat) :
    check_53829ec33b70_63 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_53829ec33b70_63 49999, check_53829ec33b70_63 50000, check_53829ec33b70_63 200000, check_53829ec33b70_63 200001) =
    (false, true, true, false) := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第六十四条　违反本条例第三十八条规定，在塞罕坝机械林场内放牧的，由林业和草原主管部门责令改正；拒不改正的，按照每只(头)牲畜处三十元以上一百元以下罚款；致使植被受到破坏的，责令限期恢复植被，造成损失的，依法承担赔偿责任。致使森林、林木受到毁坏的，依法赔偿损失；补种毁坏株数一倍以上三倍以下的树木。拒不补种树木或者补种不符合国家有关规定的，由林业和草原主管部门组织代为补种，所需费用由违法单位或者个人承担。
违反本条例第四十四条规定,破坏、非法占用森林草原防火设施设备的,由林业和草原主管部门责令停止违法行为,对个人处警告或者五百元以下罚款,对单位处一万元以上五万元以下罚款。经责令改正拒不改正的，强制执行，所需费用由违法单位或者个人承担。
罚款区间 · 「三十元以上一百元以下罚款」
-/
def check_53829ec33b70_64 := inBand 3000 10000
theorem rule_53829ec33b70_64 (fen : Nat) :
    check_53829ec33b70_64 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (check_53829ec33b70_64 2999, check_53829ec33b70_64 3000, check_53829ec33b70_64 10000, check_53829ec33b70_64 10001) =
    (false, true, true, false) := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文
第六十七条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_53829ec33b70_67 := reached 20211101
theorem rule_53829ec33b70_67 (d : Nat) (h : check_53829ec33b70_67 d) (later : Nat) (le : d ≤ later) :
    check_53829ec33b70_67 later := reached_later h le
example : ¬ check_53829ec33b70_67 20211031 ∧ check_53829ec33b70_67 20211101 := by
  unfold check_53829ec33b70_67 reached
  decide

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文
第二十六条　进入承德避暑山庄及周围寺庙的人员，禁止下列行为：
（一）在重点保护区内燃放烟花爆竹和野外用火；
（二）吸烟，携带火柴、打火机等各种火源火种；
（三）在宗教活动场所规定区域外焚香；
（四）在防火戒严期内进入防火戒严区；
（五）挪用、损毁避雷、安全防范器材和设施；
（六）翻越和损坏围墙，游泳戏水以及在承德避暑山庄及周围寺庙保护管理机构允许的时间以外进入冰面活动；
（七）攀折花木、践踏草坪、樵采、猎捕、钓鱼、放生；
（八）在文物、古树名木上涂污、刻画；
（九）在设有禁止拍摄标志区域内拍摄，或者未经承德避暑山庄及周围寺庙保护管理机构同意开展经营性拍摄；
（十）法律法规禁止的其他行为。
禁止行为 · 「进入承德避暑山庄及周围寺庙的人员，禁止下列行为：」
-/
def check_110a8015eabd_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_110a8015eabd_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_110a8015eabd_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_110a8015eabd_26, and_assoc]
example : (check_110a8015eabd_26 false false false false false false false false false false, check_110a8015eabd_26 false false false false false false false false false true, check_110a8015eabd_26 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文
第二十九条　有下列行为之一的，依照《中华人民共和国文物保护法》的有关规定给予处罚：
（一）擅自在保护范围内进行建设工程或者爆破、钻探、挖掘等作业的；
（二）在建设控制地带内进行建设工程，其设计方案未经文物行政部门同意的；
（三）擅自迁移、拆除不可移动文物的；
（四）擅自修缮不可移动文物，明显改变文物原状的；
（五）未取得文物保护工程资质证书，擅自从事文物修缮、迁移、重建的；
（六）进行建设工程，未依法进行考古调查、勘探的；
（七）使用承德避暑山庄及周围寺庙古建筑的单位未按规定保护古建筑物、附属建筑物的安全，拒不履行保养和修缮义务的。
任一情形 · 「有下列行为之一的，依照《中华人民共和国文物保护法》的有关规定给予处罚：」
-/
def check_110a8015eabd_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_110a8015eabd_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_110a8015eabd_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_110a8015eabd_29, and_assoc]
example : (check_110a8015eabd_29 false false false false false false false, check_110a8015eabd_29 false false false false false false true, check_110a8015eabd_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文
第三十一条　有下列行为之一的，由有关部门依法给予处罚：
（一）违反本条例第二十条第三款规定的，给予警告；造成严重后果的，处二千元以上二万元以下罚款；
（二）违反本条例第二十五条第二项规定的，责令其停止违法活动，限期恢复原状或者采取其他补救措施，并处一千元以上一万元以下罚款，有违法所得的，没收违法所得；
（三）损毁文物保护标志或者界桩的，处三百元以上三千元以下罚款。
任一情形 · 「有下列行为之一的，由有关部门依法给予处罚：」
-/
def check_110a8015eabd_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_110a8015eabd_31 (x1 x2 x3 : Bool) :
    check_110a8015eabd_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_110a8015eabd_31, and_assoc]
example : (check_110a8015eabd_31 false false false, check_110a8015eabd_31 false false true, check_110a8015eabd_31 true false false) =
    (false, true, true) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第二十六条　管理专利工作的部门应当自收到专利侵权纠纷处理请求书之日起五个工作日内作出是否立案的决定。决定立案的，应当自立案之日起五个工作日内将请求书副本送达被请求人，同时指定三名以上单数执法人员处理该案件；不予立案的，应当向请求人书面说明理由。
被请求人应当自收到请求书副本之日起十五日内提交答辩书和相关证据，逾期未提交答辩书和相关证据的，不影响受理部门按照规定和程序继续处理该案件。
工作日数余量 · 「自收到专利侵权纠纷处理请求书之日起五个工作日内」
-/
def check_d0d27f7af7c3_26 := remaining .workday 5
theorem rule_d0d27f7af7c3_26 (used : Nat) :
    (∃ r : Int, check_d0d27f7af7c3_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_d0d27f7af7c3_26 .workday 4, check_d0d27f7af7c3_26 .workday 5, check_d0d27f7af7c3_26 .workday 6, check_d0d27f7af7c3_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第五十二条　认定专利侵权的行政处理决定或者民事判决生效后，侵权人再次侵犯同一专利权，扰乱市场秩序的，由管理专利工作的部门责令其立即停止侵权行为，有违法所得的，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款；没有违法所得的，可以处二万元以上五万元以下的罚款；情节严重的，可以处五万元以上十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_d0d27f7af7c3_52 := inBand 2000000 5000000
theorem rule_d0d27f7af7c3_52 (fen : Nat) :
    check_d0d27f7af7c3_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d0d27f7af7c3_52 1999999, check_d0d27f7af7c3_52 2000000, check_d0d27f7af7c3_52 5000000, check_d0d27f7af7c3_52 5000001) =
    (false, true, true, false) := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文
第五十三条　电子商务平台经营者违反本条例规定，对平台内经营者实施侵犯专利行为未依法采取必要措施的，依照《中华人民共和国电子商务法》的有关规定进行处罚。
展览会、展销会、博览会、交易会等展会举办者在其经营范围内发现专利侵权、假冒专利行为未及时采取措施予以制止的，由管理专利工作的部门责令改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_d0d27f7af7c3_53 := inBand 1000000 3000000
theorem rule_d0d27f7af7c3_53 (fen : Nat) :
    check_d0d27f7af7c3_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d0d27f7af7c3_53 999999, check_d0d27f7af7c3_53 1000000, check_d0d27f7af7c3_53 3000000, check_d0d27f7af7c3_53 3000001) =
    (false, true, true, false) := by decide

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文
第四十条　有下列情形之一的，由县级以上人民政府依据国家有关规定给予奖励：
（一）在中医药医疗、教育、科研、管理、交流以及促进中西医结合等方面成绩显著的；
（二）捐献或者发掘、整理、保护有价值的中医药学术文献以及有特效的处方、诊疗技术的；
（三）非物质文化遗产代表性项目传承或者带徒授业成绩显著的；
（四）长期在基层医疗卫生机构从事中医药工作成绩显著的；
（五）对促进中医药事业发展有其他突出贡献的。
任一情形 · 「有下列情形之一的，由县级以上人民政府依据国家有关规定给予奖励：」
-/
def check_d4b8ae194634_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d4b8ae194634_40 (x1 x2 x3 x4 x5 : Bool) :
    check_d4b8ae194634_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d4b8ae194634_40, and_assoc]
example : (check_d4b8ae194634_40 false false false false false, check_d4b8ae194634_40 false false false false true, check_d4b8ae194634_40 true false false false false) =
    (false, true, true) := by decide

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文
第四十五条　中医诊所超出备案范围开展医疗活动的，由所在地县级人民政府中医药主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，责令停止执业活动。
中医诊所被责令停止执业活动的，其直接负责的主管人员自处罚决定作出之日起五年内不得在医疗机构内从事管理工作。医疗机构聘用上述不得从事管理工作的人员从事管理工作的，由原发证部门吊销执业许可证或者由原备案部门责令停止执业活动。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d4b8ae194634_45 := inBand 1000000 3000000
theorem rule_d4b8ae194634_45 (fen : Nat) :
    check_d4b8ae194634_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d4b8ae194634_45 999999, check_d4b8ae194634_45 1000000, check_d4b8ae194634_45 3000000, check_d4b8ae194634_45 3000001) =
    (false, true, true, false) := by decide

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文
第四十六条　未进行医师执业注册，擅自开展中医医疗活动的，由县级以上人民政府卫生主管部门责令其停止医疗活动，没收违法所得及其药品、器械，并处一万元以上三万元以下罚款；有下列情形之一的，责令其停止医疗活动，没收违法所得及其药品、器械，并处三万元以上九万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）擅自执业时间在三个月以上的；
（二）给患者造成伤害的；
（三）使用假药、劣药蒙骗患者的；
（四）以行医为名骗取患者钱物的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_d4b8ae194634_46 := inBand 1000000 3000000
theorem rule_d4b8ae194634_46 (fen : Nat) :
    check_d4b8ae194634_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d4b8ae194634_46 999999, check_d4b8ae194634_46 1000000, check_d4b8ae194634_46 3000000, check_d4b8ae194634_46 3000001) =
    (false, true, true, false) := by decide

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文
第四十八条　违反本条例中医医疗广告、中药药品广告规定的，依照《中华人民共和国广告法》予以处罚，并由原审查部门撤销广告批准文号，一年内不受理其广告审批申请；构成犯罪的，依法追究刑事责任。
广播、电视、报刊等媒体变相发布中医医疗广告、中药药品广告的，由市场监督管理部门责令改正，对广告发布者处五万元以上十万元以下罚款。市场监督管理部门依法给予处罚后，应当通报新闻出版、广播电视主管部门以及其他有关部门；新闻出版、广播电视主管部门以及其他有关部门应当依法对负有责任的主管人员和直接责任人员给予处分；情节严重的，可以暂停广告发布者的广告发布业务。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d4b8ae194634_48 := inBand 5000000 10000000
theorem rule_d4b8ae194634_48 (fen : Nat) :
    check_d4b8ae194634_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d4b8ae194634_48 4999999, check_d4b8ae194634_48 5000000, check_d4b8ae194634_48 10000000, check_d4b8ae194634_48 10000001) =
    (false, true, true, false) := by decide

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文
第二十五条　任何单位和个人都应当自觉维护家园清洁，不得有下列行为：
（一）在公共场所、村庄街道倾倒渣土、垃圾、生活污水、粪便，堆放秸秆、树枝、杂物；
（二）在建筑物、构筑物及其他公共设施上喷涂、张贴广告和海报等宣传品；
（三）在村庄规划区内修建临时建筑物、构筑物；
（四）其他影响家园清洁的行为。
禁止行为 · 「任何单位和个人都应当自觉维护家园清洁，不得有下列行为：」
-/
def check_7b6cd4d00a7e_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7b6cd4d00a7e_25 (x1 x2 x3 x4 : Bool) :
    check_7b6cd4d00a7e_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7b6cd4d00a7e_25, and_assoc]
example : (check_7b6cd4d00a7e_25 false false false false, check_7b6cd4d00a7e_25 false false false true, check_7b6cd4d00a7e_25 true false false false) =
    (false, true, true) := by decide

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文
第三十条　任何单位和个人都应当自觉维护田园清洁，不得有下列行为：
（一）随意丢弃农药包装物、化肥包装袋、农用薄膜等生产废弃物；
（二）在乡村道路、田间通道随意倾倒、堆放垃圾、粪便、秸秆、树枝、杂草和其他废弃物；
（三）违法砍伐村庄内部及周边、河道沟渠两侧、荒山荒坡、乡村道路和田间通道两侧的树木，破坏植被；
（四）在耕地、林地和乡村公益性墓地以外的其他地方建造坟墓；
（五）其他影响田园清洁的行为。
禁止行为 · 「任何单位和个人都应当自觉维护田园清洁，不得有下列行为：」
-/
def check_7b6cd4d00a7e_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7b6cd4d00a7e_30 (x1 x2 x3 x4 x5 : Bool) :
    check_7b6cd4d00a7e_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7b6cd4d00a7e_30, and_assoc]
example : (check_7b6cd4d00a7e_30 false false false false false, check_7b6cd4d00a7e_30 false false false false true, check_7b6cd4d00a7e_30 true false false false false) =
    (false, true, true) := by decide

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文
第三十三条　在乡村饮用水水源保护区内，禁止下列行为：
（一）设置排污口；
（二）从事规模化畜禽养殖；
（三）堆放肥料、垃圾、工业废料；
（四）使用高毒剧毒高残留农药；
（五）掩埋动物尸体；
（六）其他可能影响水质安全卫生的行为。
禁止行为 · 「在乡村饮用水水源保护区内，禁止下列行为：」
-/
def check_7b6cd4d00a7e_33 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7b6cd4d00a7e_33 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7b6cd4d00a7e_33 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7b6cd4d00a7e_33, and_assoc]
example : (check_7b6cd4d00a7e_33 false false false false false false, check_7b6cd4d00a7e_33 false false false false false true, check_7b6cd4d00a7e_33 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文
第三十七条　任何单位和个人都应当自觉维护水源清洁，不得有下列行为：
（一）向河道、湖泊、水库、沟渠等水体直接排放粪便、污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；
（二）向公共场所、村庄街道倾倒生活污水；
（三）损毁污水管网或处理设施，向其倾倒垃圾、渣土、施工泥浆等废弃物；
（四）其他影响水源清洁的行为。
禁止行为 · 「任何单位和个人都应当自觉维护水源清洁，不得有下列行为：」
-/
def check_7b6cd4d00a7e_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7b6cd4d00a7e_37 (x1 x2 x3 x4 : Bool) :
    check_7b6cd4d00a7e_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7b6cd4d00a7e_37, and_assoc]
example : (check_7b6cd4d00a7e_37 false false false false, check_7b6cd4d00a7e_37 false false false true, check_7b6cd4d00a7e_37 true false false false) =
    (false, true, true) := by decide

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文
第四十二条　违反本条例规定，损毁污水管网或者处理设施，或者向其倾倒垃圾、渣土、施工泥浆等废弃物的，由县级以上人民政府城镇排水主管部门责令改正，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_7b6cd4d00a7e_42 := inBand 10000000 30000000
theorem rule_7b6cd4d00a7e_42 (fen : Nat) :
    check_7b6cd4d00a7e_42 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_7b6cd4d00a7e_42 9999999, check_7b6cd4d00a7e_42 10000000, check_7b6cd4d00a7e_42 30000000, check_7b6cd4d00a7e_42 30000001) =
    (false, true, true, false) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第二十七条　经营性人力资源服务机构从事下列业务，应当自开展业务之日起十五日内向县级以上人民政府人力资源社会保障主管部门备案：
（一）人力资源供求信息的收集和发布；
（二）就业创业指导；
（三）人力资源管理咨询；
（四）人力资源测评；
（五）人力资源培训；
（六）承接人力资源服务外包；
（七）法律、行政法规和国家规定的其他人力资源服务。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_5e84e09d7002_27 := remaining .day 15
theorem rule_5e84e09d7002_27 (used : Nat) :
    (∃ r : Int, check_5e84e09d7002_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5e84e09d7002_27 .day 14, check_5e84e09d7002_27 .day 15, check_5e84e09d7002_27 .day 16, check_5e84e09d7002_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第三十条　经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当办理变更登记或者注销登记手续，并自登记办理完毕之日起十五日内，书面报告登记所在地县级以上人民政府人力资源社会保障主管部门。
日数余量 · 「自登记办理完毕之日起十五日内」
-/
def check_5e84e09d7002_30 := remaining .day 15
theorem rule_5e84e09d7002_30 (used : Nat) :
    (∃ r : Int, check_5e84e09d7002_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5e84e09d7002_30 .day 14, check_5e84e09d7002_30 .day 15, check_5e84e09d7002_30 .day 16, check_5e84e09d7002_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第四十五条　人力资源服务机构开展人力资源服务，不得有下列行为：
（一）发布虚假求职和招聘信息，或者发布的信息包含歧视性内容；
（二）超出核准的业务范围开展人力资源服务活动；
（三）为无合法证照的用人单位提供人力资源服务；
（四）伪造、涂改、转让人力资源服务许可证；
（五）介绍未满十六周岁的未成年人就业；
（六）介绍用人单位或者求职者从事违法活动；
（七）以欺诈、暴力、胁迫或者其他不正当手段进行人力资源服务活动，或者以招聘为名牟取不正当利益；
（八）扣押求职者的居民身份证等证件；
（九）以担保或者其他名义向求职者收取或者变相收取押金；
（十）违反规定收取服务费；
（十一）泄露或者违法使用业务活动中收集或者知悉的商业秘密和个人信息；
（十二）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源服务机构开展人力资源服务，不得有下列行为：」
-/
def check_5e84e09d7002_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_5e84e09d7002_45 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_5e84e09d7002_45 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_5e84e09d7002_45, and_assoc]
example : (check_5e84e09d7002_45 false false false false false false false false false false false false, check_5e84e09d7002_45 false false false false false false false false false false false true, check_5e84e09d7002_45 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第五十五条　县级以上人民政府人力资源社会保障主管部门和有关部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可决定的；
（二）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益的；
（三）不依法履行监督职责或者监督不力，造成严重后果的；
（四）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「县级以上人民政府人力资源社会保障主管部门和有关部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法给予处分：」
-/
def check_5e84e09d7002_55 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5e84e09d7002_55 (x1 x2 x3 x4 : Bool) :
    check_5e84e09d7002_55 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5e84e09d7002_55, and_assoc]
example : (check_5e84e09d7002_55 false false false false, check_5e84e09d7002_55 false false false true, check_5e84e09d7002_55 true false false false) =
    (false, true, true) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第五十六条　违反本条例规定，未经许可擅自从事职业中介活动的，由县级以上人民政府人力资源社会保障主管部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5e84e09d7002_56 := inBand 1000000 5000000
theorem rule_5e84e09d7002_56 (fen : Nat) :
    check_5e84e09d7002_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5e84e09d7002_56 999999, check_5e84e09d7002_56 1000000, check_5e84e09d7002_56 5000000, check_5e84e09d7002_56 5000001) =
    (false, true, true, false) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第五十七条　违反本条例规定，开展人力资源服务业务未备案，设立分支机构、办理变更或者注销登记未书面报告的，由县级以上人民政府人力资源社会保障主管部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_5e84e09d7002_57 := inBand 500000 1000000
theorem rule_5e84e09d7002_57 (fen : Nat) :
    check_5e84e09d7002_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5e84e09d7002_57 499999, check_5e84e09d7002_57 500000, check_5e84e09d7002_57 1000000, check_5e84e09d7002_57 1000001) =
    (false, true, true, false) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第五十八条　违反本条例规定，发布的招聘信息不真实、不合法或者发布的信息包含歧视性内容的，未依法开展人力资源服务业务的，由县级以上人民政府人力资源社会保障主管部门责令改正；有违法所得的，没收违法所得；拒不改正的，处一万元以上五万元以下的罚款；情节严重的，吊销人力资源服务许可证；给个人造成损害的，依法承担民事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5e84e09d7002_58 := inBand 1000000 5000000
theorem rule_5e84e09d7002_58 (fen : Nat) :
    check_5e84e09d7002_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5e84e09d7002_58 999999, check_5e84e09d7002_58 1000000, check_5e84e09d7002_58 5000000, check_5e84e09d7002_58 5000001) =
    (false, true, true, false) := by decide

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文
第五十九条　违反本条例规定，未明示有关事项、未建立健全内部制度或者未保存服务台账、未提交经营情况年度报告的，由县级以上人民政府人力资源社会保障主管部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_5e84e09d7002_59 := inBand 500000 1000000
theorem rule_5e84e09d7002_59 (fen : Nat) :
    check_5e84e09d7002_59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5e84e09d7002_59 499999, check_5e84e09d7002_59 500000, check_5e84e09d7002_59 1000000, check_5e84e09d7002_59 1000001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文
第十七条　承办单位对代表建议、批评和意见应当及时研究，对不属于本单位职责范围内的代表建议、批评和意见，应当在收到之日起五个工作日内，向交办机构说明情况，由交办机构审核后重新确定承办单位并交办。省人大常委会代表工作机构应当会同有关方面及时做好转办协调工作。
工作日数余量 · 「五个工作日内」
-/
def check_4a7ff8c618e2_17 := remaining .workday 5
theorem rule_4a7ff8c618e2_17 (used : Nat) :
    (∃ r : Int, check_4a7ff8c618e2_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4a7ff8c618e2_17 .workday 4, check_4a7ff8c618e2_17 .workday 5, check_4a7ff8c618e2_17 .workday 6, check_4a7ff8c618e2_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文
第二十七条　违反本决定规定，建设施工、矿产资源开采和加工、物料堆放、码头作业未依法采取有效措施防治扬尘污染的，由监督管理部门责令改正，处一万元以上三万元以下罚款；情节较重的，处三万元以上十万元以下罚款；拒不改正的，责令其停工停产整治。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0f9c5f9df0f8_27 := inBand 1000000 3000000
theorem rule_0f9c5f9df0f8_27 (fen : Nat) :
    check_0f9c5f9df0f8_27 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0f9c5f9df0f8_27 999999, check_0f9c5f9df0f8_27 1000000, check_0f9c5f9df0f8_27 3000000, check_0f9c5f9df0f8_27 3000001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文
第二十八条　违反本决定规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的车辆未依法采取完全密闭措施防止物料散落滴漏的，由监督管理部门责令改正，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；拒不改正的，不得上道路行驶。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_0f9c5f9df0f8_28 := inBand 200000 500000
theorem rule_0f9c5f9df0f8_28 (fen : Nat) :
    check_0f9c5f9df0f8_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_0f9c5f9df0f8_28 199999, check_0f9c5f9df0f8_28 200000, check_0f9c5f9df0f8_28 500000, check_0f9c5f9df0f8_28 500001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文
第二十九条　违反本决定规定，被确定为重点扬尘污染源的企业事业单位和其他生产经营者有下列行为之一的，由监督管理部门责令限期改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停工停产整治：
（一）未按照规定安装、使用扬尘污染物排放自动监测设备或者未按照规定与环境保护主管部门的监控设备联网，并保证监测设备正常运行的；
（二）破坏、损毁或者擅自拆除、闲置扬尘污染物排放自动监测设备的；
（三）未依法公开自动监测数据或者篡改、伪造数据的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_0f9c5f9df0f8_29 := inBand 2000000 5000000
theorem rule_0f9c5f9df0f8_29 (fen : Nat) :
    check_0f9c5f9df0f8_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_0f9c5f9df0f8_29 1999999, check_0f9c5f9df0f8_29 2000000, check_0f9c5f9df0f8_29 5000000, check_0f9c5f9df0f8_29 5000001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文
第三十一条　违反本决定规定，有下列情形之一的，受到罚款处罚的，被责令改正，拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）建设施工未依法采取扬尘污染防治措施的；
（二）矿产资源开采、加工未依法采取扬尘污染防治措施的；
（三）物料堆放未依法采取扬尘污染防治措施的。
任一情形 · 「违反本决定规定，有下列情形之一的，受到罚款处罚的，被责令改正，拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_0f9c5f9df0f8_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0f9c5f9df0f8_31 (x1 x2 x3 : Bool) :
    check_0f9c5f9df0f8_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0f9c5f9df0f8_31, and_assoc]
example : (check_0f9c5f9df0f8_31 false false false, check_0f9c5f9df0f8_31 false false true, check_0f9c5f9df0f8_31 true false false) =
    (false, true, true) := by decide

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文
第七条　船舶应当使用符合船舶大气污染物排放控制区要求的燃油。
鼓励本省管辖海域内行驶的船舶使用硫含量低于船舶大气污染物排放控制区要求的燃油。
船舶加装燃油应当选择具有相应资质的船舶燃油供给单位，鼓励受油船舶委托取得国家规定资质的燃油检测单位进行硫含量检测，向相关监管部门举报违法供油行为。
违反本条第一款规定的，由海事管理机构、渔业主管部门根据职责分工，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_af2fb4a244c4_7 := inBand 1000000 10000000
theorem rule_af2fb4a244c4_7 (fen : Nat) :
    check_af2fb4a244c4_7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_af2fb4a244c4_7 999999, check_af2fb4a244c4_7 1000000, check_af2fb4a244c4_7 10000000, check_af2fb4a244c4_7 10000001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文
第三十二条　违反本规定，餐饮经营者未建立节约用餐提醒提示制度，未在显著位置张贴或者摆放厉行节约、反对浪费的标识的，由商务等负有厉行节约、反对餐饮浪费职责的部门责令改正；拒不改正的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_18b160e79133_32 := inBand 10000 50000
theorem rule_18b160e79133_32 (fen : Nat) :
    check_18b160e79133_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_18b160e79133_32 9999, check_18b160e79133_32 10000, check_18b160e79133_32 50000, check_18b160e79133_32 50001) =
    (false, true, true, false) := by decide

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文
第三十七条　本规定自2020年11月1日起施行。
施行日 · 「本规定自2020年11月1日起施行。」
-/
def check_18b160e79133_37 := reached 20201101
theorem rule_18b160e79133_37 (d : Nat) (h : check_18b160e79133_37 d) (later : Nat) (le : d ≤ later) :
    check_18b160e79133_37 later := reached_later h le
example : ¬ check_18b160e79133_37 20201031 ∧ check_18b160e79133_37 20201101 := by
  unfold check_18b160e79133_37 reached
  decide

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文
第二十一条　本规定自2024年11月1日起施行。
施行日 · 「本规定自2024年11月1日起施行。」
-/
def check_f9c78d68042c_21 := reached 20241101
theorem rule_f9c78d68042c_21 (d : Nat) (h : check_f9c78d68042c_21 d) (later : Nat) (le : d ≤ later) :
    check_f9c78d68042c_21 later := reached_later h le
example : ¬ check_f9c78d68042c_21 20241031 ∧ check_f9c78d68042c_21 20241101 := by
  unfold check_f9c78d68042c_21 reached
  decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文
第四十四条　常务委员会会议通过和批准的地方性法规，由常务委员会办公厅以常务委员会名义通知省人民政府、省监察委员会、省高级人民法院、省人民检察院及有关单位执行，并于公布后三十日内报全国人民代表大会常务委员会、国务院备案。
日数余量 · 「三十日内」
-/
def check_f3694bfb8133_44 := remaining .day 30
theorem rule_f3694bfb8133_44 (used : Nat) :
    (∃ r : Int, check_f3694bfb8133_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3694bfb8133_44 .day 29, check_f3694bfb8133_44 .day 30, check_f3694bfb8133_44 .day 31, check_f3694bfb8133_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文
第四十五条　常务委员会会议对工作报告的审议意见和建议，由常务委员会有关工作机构分项整理，经常务委员会主管副主任批准，必要时经主任会议研究，于批准或研究后五个工作日内，以常务委员会或者办公厅的名义交由报告机关或者相关机关研究办理。
工作日数余量 · 「五个工作日内」
-/
def check_f3694bfb8133_45 := remaining .workday 5
theorem rule_f3694bfb8133_45 (used : Nat) :
    (∃ r : Int, check_f3694bfb8133_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f3694bfb8133_45 .workday 4, check_f3694bfb8133_45 .workday 5, check_f3694bfb8133_45 .workday 6, check_f3694bfb8133_45 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第十条　执行市场调节价的经营者不得有下列行为：
（一）相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益；
（二）除依法降价处理鲜活商品、季节性商品、积压商品等商品外，为了排挤竞争对手或者独占市场，以低于成本的价格倾销，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益；
（三）捏造、散布涨价信息，哄抬价格，推动商品价格过高上涨；
（四）利用虚假或者使人误解的价格手段，诱骗消费者或者其他经营者与其进行交易；
（五）提供相同商品或者服务，对具有同等交易条件的其他经营者实行价格歧视；
（六）采取抬高、压低等级等手段收购、销售商品或者提供服务，以及变相提高或者压低价格；
（七）违反法律、法规的规定牟取暴利；
（八）法律、法规禁止的其他不正当价格行为。
禁止行为 · 「执行市场调节价的经营者不得有下列行为：」
-/
def check_5c978e7381f0_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5c978e7381f0_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5c978e7381f0_10 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5c978e7381f0_10, and_assoc]
example : (check_5c978e7381f0_10 false false false false false false false false, check_5c978e7381f0_10 false false false false false false false true, check_5c978e7381f0_10 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第十一条　执行政府指导价、政府定价的经营者不得有下列行为：
（一）超出政府指导价浮动幅度制定价格；
（二）高于或者低于政府定价制定价格；
（三）擅自制定属于政府指导价、政府定价范围内的商品或者服务价格；
（四）提前或者推迟执行政府指导价、政府定价；
（五）自立收费项目或者自定标准收费；
（六）采取分解收费项目、重复收费、扩大收费范围等方式变相提高收费标准；
（七）对政府明令取消的收费项目继续收费；
（八）违反规定以保证金、抵押金等形式变相收费；
（九）强制或者变相强制服务并收费；
（十）不按照规定提供服务而收费；
（十一）不执行政府指导价、政府定价的其他行为。
禁止行为 · 「执行政府指导价、政府定价的经营者不得有下列行为：」
-/
def check_5c978e7381f0_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_5c978e7381f0_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_5c978e7381f0_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_5c978e7381f0_11, and_assoc]
example : (check_5c978e7381f0_11 false false false false false false false false false false false, check_5c978e7381f0_11 false false false false false false false false false false true, check_5c978e7381f0_11 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第十二条　实施法定价格干预措施、紧急措施期间，经营者不得有下列行为：
（一）不执行提价申报或者调价备案制度；
（二）超过规定的差价率、利润率幅度；
（三）不执行规定的限价、最低保护价；
（四）不执行集中定价权限措施；
（五）不执行冻结价格措施；
（六）不执行法定的价格干预措施、紧急措施的其他行为。
禁止行为 · 「实施法定价格干预措施、紧急措施期间，经营者不得有下列行为：」
-/
def check_5c978e7381f0_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5c978e7381f0_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5c978e7381f0_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5c978e7381f0_12, and_assoc]
example : (check_5c978e7381f0_12 false false false false false false, check_5c978e7381f0_12 false false false false false true, check_5c978e7381f0_12 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第十三条　行政事业性收费单位不得有下列行为：
（一）高于或者低于国家和省规定标准收费；
（二）提前或者推迟执行国家和省规定标准收费；
（三）自立收费项目、自定标准收费；
（四）未履行管理职责、不提供服务或者降低服务标准收费；
（五）对已明令取消或者停止执行的收费，不停止执行或者变更名称继续收费；
（六）不执行收费减免优惠政策收费；
（七）行政机关将职权范围内的公务活动变无偿为有偿进行收费或转移到其他单位进行收费；
（八）法律、法规禁止的其他收费行为。
禁止行为 · 「行政事业性收费单位不得有下列行为：」
-/
def check_5c978e7381f0_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5c978e7381f0_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5c978e7381f0_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5c978e7381f0_13, and_assoc]
example : (check_5c978e7381f0_13 false false false false false false false false, check_5c978e7381f0_13 false false false false false false false true, check_5c978e7381f0_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文
第二十条　有下列情形之一的，县级以上人民政府价格主管部门可以采取公告、会议、书面通知、约谈等方式，提醒告诫相关经营者、行业组织等履行价格义务和可能承担的法律责任：
（一）重要商品和服务价格显著上涨或者有可能显著上涨时；
（二）市场价格总水平剧烈波动等异常状态时；
（三）价格举报问题集中或者呈上升趋势时；
（四）出现社会反映强烈的价格问题时；
（五）价格政策出台或者变动时；
（六）季节性、周期性价格行为发生时；
（七）节假日或者重大活动期间；
（八）依法应当提醒告诫的其他情形。
任一情形 · 「有下列情形之一的，县级以上人民政府价格主管部门可以采取公告、会议、书面通知、约谈等方式，提醒告诫相关经营者、行业组织等履行价格义务和可能承担的法律责任：」
-/
def check_5c978e7381f0_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5c978e7381f0_20 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5c978e7381f0_20 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5c978e7381f0_20, and_assoc]
example : (check_5c978e7381f0_20 false false false false false false false false, check_5c978e7381f0_20 false false false false false false false true, check_5c978e7381f0_20 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第十条　职工方协商代表由工会选派或者职工民主推选产生。一线岗位职工协商代表应当不低于三分之一。首席协商代表应当由工会主席或者其书面委托的本方其他协商代表担任。工会主席出缺的，首席代表由工会负责人担任或者从职工方协商代表中推举产生。
企业方协商代表由企业法定代表人确定，首席代表由企业法定代表人或者其书面委托的本企业其他管理人员担任。
集体协商双方可以书面委托本企业以外的专业人员作为本方协商代表，但其不得担任首席代表，人数不得超过本方代表人数的三分之一。
协商代表产生后，应当于三个工作日内向全体职工公示。
工作日数余量 · 「三个工作日内」
-/
def check_2e375e61cdda_10 := remaining .workday 3
theorem rule_2e375e61cdda_10 (used : Nat) :
    (∃ r : Int, check_2e375e61cdda_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_2e375e61cdda_10 .workday 2, check_2e375e61cdda_10 .workday 3, check_2e375e61cdda_10 .workday 4, check_2e375e61cdda_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第二十四条　职工方或者企业提出集体协商要约，对方应当自接到要约书之日起十五日内给予书面答复，商定协商时间、地点、内容及其他事项，无正当理由不得拒绝或者拖延。
日数余量 · 「自接到要约书之日起十五日内」
-/
def check_2e375e61cdda_24 := remaining .day 15
theorem rule_2e375e61cdda_24 (used : Nat) :
    (∃ r : Int, check_2e375e61cdda_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2e375e61cdda_24 .day 14, check_2e375e61cdda_24 .day 15, check_2e375e61cdda_24 .day 16, check_2e375e61cdda_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第三十条　企业应当自订立集体合同之日起七日内，将下列材料报送有管辖权的人力资源社会保障行政主管部门：
（一）集体合同或者专项集体合同文本；
（二）集体合同或者专项集体合同送审表；
（三）协商双方及其代表的基本情况；
（四）集体协商过程的情况说明；
（五）职工代表大会或者职工大会通过集体合同或者专项集体合同草案情况的决议。
人力资源社会保障行政主管部门应当自收到集体合同文本之日起十五日内进行合法性审查，未提出书面异议的，集体合同即行生效；提出书面异议的，协商双方应当对提出异议的条款进行协商、修改，并经职工代表大会或者职工大会审议通过后重新报送审查。
企业应当自集体合同生效之日起五日内将集体合同文本向全体职工公布。职工方应当将生效的集体合同文本报上一级工会备案。
日数余量 · 「自订立集体合同之日起七日内」
-/
def check_2e375e61cdda_30 := remaining .day 7
theorem rule_2e375e61cdda_30 (used : Nat) :
    (∃ r : Int, check_2e375e61cdda_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2e375e61cdda_30 .day 6, check_2e375e61cdda_30 .day 7, check_2e375e61cdda_30 .day 8, check_2e375e61cdda_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第三十八条　行业性、区域性集体合同由企业方代表或者工会负责将集体合同以及相关材料七日内报送人力资源社会保障行政主管部门。
人力资源社会保障行政主管部门自收到集体合同文本之日起十五日内未提出书面异议的，集体合同即行生效。
行业性、区域性集体合同所涉及的各企业应当将合同文本与企业补充协议一同向职工公布。
日数余量 · 「自收到集体合同文本之日起十五日内」
-/
def check_2e375e61cdda_38 := remaining .day 15
theorem rule_2e375e61cdda_38 (used : Nat) :
    (∃ r : Int, check_2e375e61cdda_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2e375e61cdda_38 .day 14, check_2e375e61cdda_38 .day 15, check_2e375e61cdda_38 .day 16, check_2e375e61cdda_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第四十四条　开展集体协商、签订集体合同，职工方与企业发生争议的，职工方可以向企业所在地地方总工会提出协调请求，企业所在地地方总工会应当及时介入，指导、帮助职工方与企业依法开展协商，协调双方达成一致意见；企业代表组织应当及时介入，指导、督促企业依法与职工方开展集体协商，协助企业维护正常生产经营秩序，协调双方达成一致意见。
经协调未能解决争议的，任何一方或者双方可以向人力资源社会保障行政主管部门申请协调处理；集体协商双方未提请协调处理的，人力资源社会保障行政主管部门认为必要的，也可以进行协调处理。
人力资源社会保障行政主管部门应当自受理协调处理申请之日起三十日内处理完毕，制作《协调处理协议书》，并监督执行。争议复杂需要延期的，延长期限不得超过十五日，并应当向争议双方说明延期的理由。
日数余量 · 「自受理协调处理申请之日起三十日内」
-/
def check_2e375e61cdda_44 := remaining .day 30
theorem rule_2e375e61cdda_44 (used : Nat) :
    (∃ r : Int, check_2e375e61cdda_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2e375e61cdda_44 .day 29, check_2e375e61cdda_44 .day 30, check_2e375e61cdda_44 .day 31, check_2e375e61cdda_44 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文
第四十七条　企业违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源社会保障行政主管部门责令限期整改；逾期不改的，处以五千元以上一万元以下罚款，并将其列为不良信用企业，纳入人力资源社会保障信用体系和公共信用信息共享平台；情节严重，造成职工怠工、停工等群体性事件，产生恶劣社会影响的，处十万元以上十五万元以下罚款，同时对企业法定代表人或者企业主要负责人处一万元以上二万元以下罚款，企业三年内不得享受各级政府的奖励和扶持政策：
（一）拒绝或者拖延集体协商的；
（二）协商一致，拒绝签订集体合同的；
（三）拒不履行或者不完全履行已经生效的集体合同的；
（四）拒绝提供或者不按时、不如实提供集体协商所需资料的；
（五）拒绝为协商代表开展协商提供必要工作时间和工作条件的；
（六）阻挠上级工会帮助、指导职工开展集体协商的；
（七）不按照规定报送集体合同文本及相关审查资料的；
（八）阻挠监督检查，或者违反本条例规定拒绝协调处理的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_2e375e61cdda_47 := inBand 500000 1000000
theorem rule_2e375e61cdda_47 (fen : Nat) :
    check_2e375e61cdda_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_2e375e61cdda_47 499999, check_2e375e61cdda_47 500000, check_2e375e61cdda_47 1000000, check_2e375e61cdda_47 1000001) =
    (false, true, true, false) := by decide

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文
第五十四条　违反本条例规定，省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门及其工作人员有下列行为之一，由有权机关责令改正;情节严重的,对直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的,依法追究刑事责任：
（一）变相设定或者实施行政许可，继续实施或者变相实施已取消的行政许可，或者转由行业协会商会或者其他组织实施已取消的行政许可的；
（二）对符合法定条件的行政许可申请不予受理的；
（三）申请人提交的申请材料不齐全或者不符合法定形式，不当场书面告知申请人需要补正的全部内容或者未在五个工作日内一次性书面告知的；
（四）不依法公开应当公开的事项的；
（五）对符合法定条件的申请人不予行政许可或者不在法定期限内作出准予行政许可决定的；
（六）为市场主体指定或者变相指定中介服务机构，或者违法强制市场主体接受中介服务的。
任一情形 · 「违反本条例规定，省人民政府政务服务管理机构、行政审批部门、承担行政审批的行业主管部门及其工作人员有下列行为之一，由有权机关责令改正;情节严重的,对直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的,依法追究刑事责任：」
-/
def check_cf896130120c_54 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cf896130120c_54 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cf896130120c_54 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cf896130120c_54, and_assoc]
example : (check_cf896130120c_54 false false false false false false, check_cf896130120c_54 false false false false false true, check_cf896130120c_54 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文
第五十八条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_cf896130120c_58 := reached 20221201
theorem rule_cf896130120c_58 (d : Nat) (h : check_cf896130120c_58 d) (later : Nat) (le : d ≤ later) :
    check_cf896130120c_58 later := reached_later h le
example : ¬ check_cf896130120c_58 20221130 ∧ check_cf896130120c_58 20221201 := by
  unfold check_cf896130120c_58 reached
  decide

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文
第三十二条　供热企业违反本规定，有下列行为之一的，由县级以上人民政府供热主管部门责令限期改正；逾期不改正的，给予以下处罚：
（一）擅自变更居民热用户供热起止时间，推迟供热、提前停热、中断供热的，处十万元以上五十万元以下的罚款；
（二）擅自停业的，处十万元以上五十万元以下的罚款；
（三）供热设备设施发生故障，未立即组织抢修恢复供热的，处一万元以上二万元以下的罚款；
（四）拒不履行检查、维修、保养和更新改造义务的，处二万元以上十万元以下的罚款。
违反本条第（一）项或者第（二）项规定，情节严重的，由县级以上人民政府供热主管部门吊销供热经营许可证。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_cd7fc4f3f073_32 := inBand 1000000 2000000
theorem rule_cd7fc4f3f073_32 (fen : Nat) :
    check_cd7fc4f3f073_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_cd7fc4f3f073_32 999999, check_cd7fc4f3f073_32 1000000, check_cd7fc4f3f073_32 2000000, check_cd7fc4f3f073_32 2000001) =
    (false, true, true, false) := by decide

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文
第四十四条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_7f143edc13b5_44 := reached 20180901
theorem rule_7f143edc13b5_44 (d : Nat) (h : check_7f143edc13b5_44 d) (later : Nat) (le : d ≤ later) :
    check_7f143edc13b5_44 later := reached_later h le
example : ¬ check_7f143edc13b5_44 20180831 ∧ check_7f143edc13b5_44 20180901 := by
  unfold check_7f143edc13b5_44 reached
  decide

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文
第二十三条　按照本条例规定，应当使用预拌混凝土和预拌砂浆的大中型基础设施建设项目，有下列情形之一的，可以在施工现场搅拌混凝土和砂浆，但应当在施工前向当地人民政府散装水泥行政主管部门备案：
（一）预拌混凝土、预拌砂浆无法运达施工现场的；
（二）需要使用特种混凝土、特种砂浆或者施工工艺有特殊要求，当地预拌混凝土、预拌砂浆生产企业无法供应的；
（三）混凝土使用总量不足二百立方米或者一次性使用量不足八立方米的；
（四）砂浆使用总量不足一百吨的；
（五）在施工现场周边三十公里范围内不能足量供应预拌混凝土、五十公里范围内不能足量供应预拌砂浆的；
（六）其他规定的特殊情形。
任一情形 · 「按照本条例规定，应当使用预拌混凝土和预拌砂浆的大中型基础设施建设项目，有下列情形之一的，可以在施工现场搅拌混凝土和砂浆，但应当在施工前向当地人民政府散装水泥行政主管部门备案：」
-/
def check_9a942f8bab6c_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9a942f8bab6c_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9a942f8bab6c_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9a942f8bab6c_23, and_assoc]
example : (check_9a942f8bab6c_23 false false false false false false, check_9a942f8bab6c_23 false false false false false true, check_9a942f8bab6c_23 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文
第三十二条　违反本条例规定，使用袋装水泥在施工现场搅拌混凝土和砂浆的，由县级以上人民政府散装水泥行政主管部门予以警告，责令限期改正；逾期不改正的，处以每吨三百元以上五百元以下罚款。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_9a942f8bab6c_32 := inBand 30000 50000
theorem rule_9a942f8bab6c_32 (fen : Nat) :
    check_9a942f8bab6c_32 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_9a942f8bab6c_32 29999, check_9a942f8bab6c_32 30000, check_9a942f8bab6c_32 50000, check_9a942f8bab6c_32 50001) =
    (false, true, true, false) := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文
第三十五条　违反本条例规定，建设单位在开展咨询、设计、施工、监理、材料设备购置以及相关招标活动时，未明示建设工程绿色建筑等级要求的，或者在组织工程竣工验收时，未对是否符合绿色建筑等级要求进行查验，或者将不符合绿色建筑等级要求的工程通过竣工验收的，由县级以上人民政府住房城乡建设主管部门责令改正，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_a3771ea957b4_35 := inBand 20000000 50000000
theorem rule_a3771ea957b4_35 (fen : Nat) :
    check_a3771ea957b4_35 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_a3771ea957b4_35 19999999, check_a3771ea957b4_35 20000000, check_a3771ea957b4_35 50000000, check_a3771ea957b4_35 50000001) =
    (false, true, true, false) := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文
第三十六条　违反本条例规定，有下列行为之一的，由县级以上人民政府住房城乡建设主管部门责令改正，处十万元以上三十万元以下的罚款：
（一）设计单位未按照绿色建筑等级要求进行工程方案设计和施工图设计，或者未编制绿色建筑设计说明或者专篇的；
（二）施工图设计文件审查机构未按照绿色建筑等级要求审查施工图设计文件，或者为未经审查或者经审查不符合要求的建设项目出具施工图设计文件审查合格证书的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府住房城乡建设主管部门责令改正，处十万元以上三十万元以下的罚款：」
-/
def check_a3771ea957b4_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a3771ea957b4_36 (x1 x2 : Bool) :
    check_a3771ea957b4_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a3771ea957b4_36]
example : (check_a3771ea957b4_36 false false, check_a3771ea957b4_36 false true, check_a3771ea957b4_36 true false) =
    (false, true, true) := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文
第三十九条　违反本条例规定，房地产开发企业销售商品房，未在商品房买卖合同、质量保证书和使用说明书中载明绿色建筑等级，以及节能措施、节水设施设备的保修期限、保护要求等内容的，由县级以上人民政府住房城乡建设主管部门责令限期改正，逾期不改正的，处三万元以上五万元以下的罚款；对以上信息作虚假宣传的，责令改正，处五万元以上二十万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_a3771ea957b4_39 := inBand 3000000 5000000
theorem rule_a3771ea957b4_39 (fen : Nat) :
    check_a3771ea957b4_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_a3771ea957b4_39 2999999, check_a3771ea957b4_39 3000000, check_a3771ea957b4_39 5000000, check_a3771ea957b4_39 5000001) =
    (false, true, true, false) := by decide

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文
第五十四条　禁止利用网络实施下列行为：
（一）危害国家安全、损害国家利益和社会公共利益；
（二）危害网络安全；
（三）侵犯知识产权、商业秘密、个人隐私以及个人和组织的合法权益；
（四）散布谣言，谎报险情、疫情、警情扰乱公共秩序；
（五）制作、散布淫秽、色情、暴力、恐怖或者教唆犯罪的信息；
（六）法律、行政法规禁止实施的其他行为。
禁止行为 · 「禁止利用网络实施下列行为：」
-/
def check_c9b994ca9f88_54 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c9b994ca9f88_54 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c9b994ca9f88_54 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c9b994ca9f88_54, and_assoc]
example : (check_c9b994ca9f88_54 false false false false false false, check_c9b994ca9f88_54 false false false false false true, check_c9b994ca9f88_54 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文
第六十二条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_c9b994ca9f88_62 := reached 20210501
theorem rule_c9b994ca9f88_62 (d : Nat) (h : check_c9b994ca9f88_62 d) (later : Nat) (le : d ≤ later) :
    check_c9b994ca9f88_62 later := reached_later h le
example : ¬ check_c9b994ca9f88_62 20210430 ∧ check_c9b994ca9f88_62 20210501 := by
  unfold check_c9b994ca9f88_62 reached
  decide

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文
第六十二条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_094226f769fc_62 := reached 20260501
theorem rule_094226f769fc_62 (d : Nat) (h : check_094226f769fc_62 d) (later : Nat) (le : d ≤ later) :
    check_094226f769fc_62 later := reached_later h le
example : ¬ check_094226f769fc_62 20260430 ∧ check_094226f769fc_62 20260501 := by
  unfold check_094226f769fc_62 reached
  decide

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文
第五十五条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_0ddd2fef7141_55 := reached 20200501
theorem rule_0ddd2fef7141_55 (d : Nat) (h : check_0ddd2fef7141_55 d) (later : Nat) (le : d ≤ later) :
    check_0ddd2fef7141_55 later := reached_later h le
example : ¬ check_0ddd2fef7141_55 20200430 ∧ check_0ddd2fef7141_55 20200501 := by
  unfold check_0ddd2fef7141_55 reached
  decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文
第十三条　辅警应当遵守宪法和法律法规，忠于职守、服从命令、纪律严明、文明履职，不得有下列行为：
（一）组织或者参加非法集会、游行、示威等活动；
（二）泄露国家秘密、工作秘密、商业秘密或者公民个人信息；
（三）包庇、纵容违法犯罪活动；
（四）利用工作之便为自己或者他人谋取不当利益；
（五）不履行或者不正确履行职责；
（六）态度蛮横、行为粗暴、故意刁难或者吃拿卡要；
（七）从事或者参与同履行职责相关的营利性活动；
（八）其他违法违规或者超越权限的行为。
禁止行为 · 「辅警应当遵守宪法和法律法规，忠于职守、服从命令、纪律严明、文明履职，不得有下列行为：」
-/
def check_b4cb86695b0f_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_b4cb86695b0f_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_b4cb86695b0f_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_b4cb86695b0f_13, and_assoc]
example : (check_b4cb86695b0f_13 false false false false false false false false, check_b4cb86695b0f_13 false false false false false false false true, check_b4cb86695b0f_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文
第四十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_b4cb86695b0f_45 := reached 20220101
theorem rule_b4cb86695b0f_45 (d : Nat) (h : check_b4cb86695b0f_45 d) (later : Nat) (le : d ≤ later) :
    check_b4cb86695b0f_45 later := reached_later h le
example : ¬ check_b4cb86695b0f_45 20211231 ∧ check_b4cb86695b0f_45 20220101 := by
  unfold check_b4cb86695b0f_45 reached
  decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文
第六十五条　违反本条例规定，未按照核准的规划要求配套建设社区养老服务设施,或者未经法定程序擅自改变养老服务设施建设用地用途的,由自然资源或者负有相关职责的部门依法查处。
违反本条例规定，未经法定程序擅自改变养老服务设施使用性质的，由民政部门责令限期改正；逾期不改正的，责令退回补贴资金和有关费用，并处五万元以上十五万元以下的罚款，情节严重的，处十五万元以上三十万元以下的罚款。
违反本条例规定，侵占、损坏、擅自拆除养老服务设施的，由民政部门责令限期改正；逾期不改正的，责令退回补贴资金和有关费用，并处十万元以上二十万元以下的罚款；情节严重的，处二十万元以上六十万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_12d8829bab6e_65 := inBand 5000000 15000000
theorem rule_12d8829bab6e_65 (fen : Nat) :
    check_12d8829bab6e_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_12d8829bab6e_65 4999999, check_12d8829bab6e_65 5000000, check_12d8829bab6e_65 15000000, check_12d8829bab6e_65 15000001) =
    (false, true, true, false) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文
第六十八条　违反本条例规定，养老机构擅自暂停或者终止服务，未妥善安置入住老年人的，由民政部门责令改正，并处一万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_12d8829bab6e_68 := inBand 1000000 10000000
theorem rule_12d8829bab6e_68 (fen : Nat) :
    check_12d8829bab6e_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_12d8829bab6e_68 999999, check_12d8829bab6e_68 1000000, check_12d8829bab6e_68 10000000, check_12d8829bab6e_68 10000001) =
    (false, true, true, false) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文
第七十条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_12d8829bab6e_70 := reached 20210701
theorem rule_12d8829bab6e_70 (d : Nat) (h : check_12d8829bab6e_70 d) (later : Nat) (le : d ≤ later) :
    check_12d8829bab6e_70 later := reached_later h le
example : ¬ check_12d8829bab6e_70 20210630 ∧ check_12d8829bab6e_70 20210701 := by
  unfold check_12d8829bab6e_70 reached
  decide

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文
第四十六条　违反本条例第三十五条第二款规定的，由县（市、区）人民政府农业机械安全监理机构责令限期改正；逾期不改正的，责令停止使用，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_f7dd40b06231_46 := inBand 10000 50000
theorem rule_f7dd40b06231_46 (fen : Nat) :
    check_f7dd40b06231_46 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_f7dd40b06231_46 9999, check_f7dd40b06231_46 10000, check_f7dd40b06231_46 50000, check_f7dd40b06231_46 50001) =
    (false, true, true, false) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第十四条　以其他方式承包土地的，颁发土地承包经营权证或者林权证等证书，应当按照下列程序办理：
（一）承包方向乡、镇人民政府提交土地承包合同、土地承包经营权证或者林权证等登记申请书；
（二）乡、镇人民政府自收到登记申请书之日起十五日内，对发包方和承包方的资格、发包程序、承包期限、承包地用途等予以初审，并在登记申请书上签署意见；
（三）承包方持乡、镇人民政府初审通过的土地承包经营权证或者林权证等登记申请书和土地承包合同、土地承包方案等材料，向县级人民政府农业、林业等农村土地承包管理部门申请土地承包经营权证或者林权证等登记；
（四）县级人民政府农业、林业等农村土地承包管理部门自收到登记申请书之日起六十日内完成审核，对符合条件的，编制登记簿，并报县级人民政府。县级人民政府自收到审核材料之日起十日内，颁发土地承包经营权证或者林权证等证书。
日数余量 · 「自收到登记申请书之日起十五日内」
-/
def check_178af47c225c_14 := remaining .day 15
theorem rule_178af47c225c_14 (used : Nat) :
    (∃ r : Int, check_178af47c225c_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_178af47c225c_14 .day 14, check_178af47c225c_14 .day 15, check_178af47c225c_14 .day 16, check_178af47c225c_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第二十五条　以家庭承包方式承包的土地，土地承包经营权流转采取转让方式的，应当符合下列条件：
（一）转出方有稳定的非农职业或者有稳定的收入来源；
（二）转出方有民事行为能力的家庭各成员签字确认；
（三）受让方为从事农业生产经营的农户；
（四）发包方在转让合同书上签字盖章。
全部条件 · 「以家庭承包方式承包的土地，土地承包经营权流转采取转让方式的，应当符合下列条件：」
-/
def check_178af47c225c_25 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_178af47c225c_25 (x1 x2 x3 x4 : Bool) :
    check_178af47c225c_25 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_178af47c225c_25, and_assoc]
example : (check_178af47c225c_25 true true true true, check_178af47c225c_25 true true true false, check_178af47c225c_25 false true true true) =
    (true, false, false) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第三十三条　土地承包期内，有下列情形之一的，发包方应当与承包方变更土地承包合同，并依法办理土地承包经营权证或者林权证等证书的变更手续：
（一）承包方提出书面申请，自愿交回以家庭承包方式承包的部分承包地的；
（二）承包方的部分承包地被依法征收、征用或者占用的；
（三）依法调整土地后，承包方的承包地面积发生变化的；
（四）法律、行政法规规定的其他情形。
任一情形 · 「土地承包期内，有下列情形之一的，发包方应当与承包方变更土地承包合同，并依法办理土地承包经营权证或者林权证等证书的变更手续：」
-/
def check_178af47c225c_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_178af47c225c_33 (x1 x2 x3 x4 : Bool) :
    check_178af47c225c_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_178af47c225c_33, and_assoc]
example : (check_178af47c225c_33 false false false false, check_178af47c225c_33 false false false true, check_178af47c225c_33 true false false false) =
    (false, true, true) := by decide

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文
第三十四条　土地承包期内，有下列情形之一的，发包方应当解除或者终止土地承包合同，并依法提请发证机关收回或者注销土地承包经营权证、林权证等证书：
（一）承包方提出书面申请，自愿交回以家庭承包方式承包的全部承包地的；
（二）承包方的全部承包地被依法征收、征用或者占用的；
（三）承包方全家迁入设区的市并转为城镇居民户口，其以家庭承包方式承包的耕地或者草地交回发包方或者被发包方依法收回的；
（四）承包林地或者以其他方式承包土地的承包方家庭消亡并无继承人的；
（五）法律、行政法规规定的其他情形。
任一情形 · 「土地承包期内，有下列情形之一的，发包方应当解除或者终止土地承包合同，并依法提请发证机关收回或者注销土地承包经营权证、林权证等证书：」
-/
def check_178af47c225c_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_178af47c225c_34 (x1 x2 x3 x4 x5 : Bool) :
    check_178af47c225c_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_178af47c225c_34, and_assoc]
example : (check_178af47c225c_34 false false false false false, check_178af47c225c_34 false false false false true, check_178af47c225c_34 true false false false false) =
    (false, true, true) := by decide

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文
第九条　农村集体经济组织取得、变更或者终止集体资产所有权，其集体资产数额较大的，须经其成员会议或者其代表会议讨论同意，并在集体资产所有权取得、变更或者终止之日起三十日内，向乡（镇）农村经济经营管理机构备案。
前款规定集体资产数额较大的具体限额，由县级人民政府农业行政主管部门确定。
日数余量 · 「三十日内」
-/
def check_42084d06dd79_9 := remaining .day 30
theorem rule_42084d06dd79_9 (used : Nat) :
    (∃ r : Int, check_42084d06dd79_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_42084d06dd79_9 .day 29, check_42084d06dd79_9 .day 30, check_42084d06dd79_9 .day 31, check_42084d06dd79_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文
第二十八条　国家机关及其工作人员不得有下列行为：
（一）非法干预农民合作社及其成员正当的生产经营活动；
（二）侵占、挪用、截留、私分或者以其他方式侵占农民合作社及其成员合法财产；
（三）非法向农民合作社及其成员收费、罚款、摊派；
（四）强迫农民合作社及其成员接受有偿服务；
（五）对不符合登记条件的农民合作社予以登记，或者对符合登记条件的农民合作社不予登记；
（六）弄虚作假骗取国家财政补助资金；
（七）侵害农民合作社及其成员合法权益的其他情形。
禁止行为 · 「国家机关及其工作人员不得有下列行为：」
-/
def check_93c79d4d222c_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_93c79d4d222c_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_93c79d4d222c_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_93c79d4d222c_28, and_assoc]
example : (check_93c79d4d222c_28 false false false false false false false, check_93c79d4d222c_28 false false false false false false true, check_93c79d4d222c_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文
第四十九条　工会组织对用人单位侵犯农民工合法权益的行为，应当依法提出纠正意见。用人单位应当在接到工会意见十五日内书面答复处理结果。对不纠正又不答复的，工会组织可以提请县级以上人民政府人力资源和社会保障等有关行政部门依法处理。
县级以上人民政府人力资源和社会保障等有关行政部门对本级工会组织提请处理的用人单位的违法行为，应当依法处理，并在六十日内将处理情况书面告知工会。
日数余量 · 「六十日内」
-/
def check_452f45bcf5e9_49 := remaining .day 60
theorem rule_452f45bcf5e9_49 (used : Nat) :
    (∃ r : Int, check_452f45bcf5e9_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_452f45bcf5e9_49 .day 59, check_452f45bcf5e9_49 .day 60, check_452f45bcf5e9_49 .day 61, check_452f45bcf5e9_49 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文
第五十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，处一千元以上一万元以下罚款：
（一）犬只免疫接种点未按规定建立免疫档案、免疫记录的；
（二）未将动物防疫相关信息录入动物防疫信息化系统的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府农业农村主管部门责令改正，处一千元以上一万元以下罚款：」
-/
def check_91cccdceef71_52 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_91cccdceef71_52 (x1 x2 : Bool) :
    check_91cccdceef71_52 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_91cccdceef71_52]
example : (check_91cccdceef71_52 false false, check_91cccdceef71_52 false true, check_91cccdceef71_52 true false) =
    (false, true, true) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文
第五十三条　饲养者未按照规定定期对犬只进行兽用狂犬病疫苗免疫接种的，由县级以上人民政府农业农村主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由县级以上人民政府农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_91cccdceef71_53 := inBand 100000 500000
theorem rule_91cccdceef71_53 (fen : Nat) :
    check_91cccdceef71_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_91cccdceef71_53 99999, check_91cccdceef71_53 100000, check_91cccdceef71_53 500000, check_91cccdceef71_53 500001) =
    (false, true, true, false) := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文
第五十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_91cccdceef71_57 := reached 20250101
theorem rule_91cccdceef71_57 (d : Nat) (h : check_91cccdceef71_57 d) (later : Nat) (le : d ≤ later) :
    check_91cccdceef71_57 later := reached_later h le
example : ¬ check_91cccdceef71_57 20241231 ∧ check_91cccdceef71_57 20250101 := by
  unfold check_91cccdceef71_57 reached
  decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第十七条　现场监察应当制作笔录，并由劳动和社会保障监察人员和被检查单位有关负责人签名盖章，被检查人拒绝签名盖章的，应当由劳动和社会保障监察人员注明拒签事由。
劳动和社会保障行政部门可以向被检查单位下达劳动和社会保障监察询问通知书，被检查单位应当在十日内作出书面答复。
日数余量 · 「十日内」
-/
def check_d625ad9909b8_17 := remaining .day 10
theorem rule_d625ad9909b8_17 (used : Nat) :
    (∃ r : Int, check_d625ad9909b8_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d625ad9909b8_17 .day 9, check_d625ad9909b8_17 .day 10, check_d625ad9909b8_17 .day 11, check_d625ad9909b8_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第十八条　劳动和社会保障行政部门对投诉、举报或者监察中发现的问题，应当按照下列情况分别作出处理：
（一）对违反劳动和社会保障法律、法规行为的投诉、举报或者监察中发现的问题，应当在七日内决定是否立案，并通知投诉人或举报人；
（二）对违法事实不成立的，应当终止检查，并及时告知被检查单位；
（三）对违法行为轻微，依法可以不予处罚的，应当向被检查单位下达限期改正指令书，被检查单位应当在规定时间内改正，并书面报告改正情况；
（四）对违反劳动和社会保障法律、法规，依法应当给予行政处罚的，应当立案，并依照《中华人民共和国行政处罚法》规定的程序给予行政处罚；
（五）对属于劳动争议纠纷的，应当告知当事人可以依法申请调解、仲裁或者提起诉讼；
（六）对属于其他行政部门职责范围的案件，应当及时移送有处理权的部门依法查处；
（七）对涉嫌犯罪的，应当移送司法机关依法处理。
日数余量 · 「七日内」
-/
def check_d625ad9909b8_18 := remaining .day 7
theorem rule_d625ad9909b8_18 (used : Nat) :
    (∃ r : Int, check_d625ad9909b8_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d625ad9909b8_18 .day 6, check_d625ad9909b8_18 .day 7, check_d625ad9909b8_18 .day 8, check_d625ad9909b8_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第二十二条　用人单位或者就业服务机构违反有关规定，有下列行为之一的，由县级以上人民政府劳动和社会保障行政部门责令改正，并予以罚款：
（一）非法介绍、招用未满16周岁未成年人的，限期送回原居住地，并按照每介绍一人处以一千五百元罚款，每招用一人使用一个月（未满一个月按一个月计算）处以一千五百元以上三千元以下罚款；情节严重属于企业和个体经济组织的，由工商行政管理部门吊销营业执照；
（二）招用劳动者收取抵押金、保证金以及扣留劳动者证件或者档案的，按照每涉及一人处以五百元以上一千元以下罚款；
（三）介绍或者招用未取得职业资格证书的劳动者从事国家规定实行就业准入职业工作的，按照每涉及一人处以五百元以上一千元以下罚款。
任一情形 · 「用人单位或者就业服务机构违反有关规定，有下列行为之一的，由县级以上人民政府劳动和社会保障行政部门责令改正，并予以罚款：」
-/
def check_d625ad9909b8_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d625ad9909b8_22 (x1 x2 x3 : Bool) :
    check_d625ad9909b8_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d625ad9909b8_22, and_assoc]
example : (check_d625ad9909b8_22 false false false, check_d625ad9909b8_22 false false true, check_d625ad9909b8_22 true false false) =
    (false, true, true) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第二十三条　用人单位未按规定与劳动者订立书面劳动合同或者违反规定条件解除劳动合同的，由县级以上人民政府劳动和社会保障行政部门责令限期改正，逾期不改正的，按照每涉及一人处以五百元以上一千元以下罚款；对劳动者造成损害的，依法承担赔偿责任。
劳动者违反规定条件解除劳动合同或者违反合同中约定的保密事项，给用人单位造成经济损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_d625ad9909b8_23 := inBand 50000 100000
theorem rule_d625ad9909b8_23 (fen : Nat) :
    check_d625ad9909b8_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_d625ad9909b8_23 49999, check_d625ad9909b8_23 50000, check_d625ad9909b8_23 100000, check_d625ad9909b8_23 100001) =
    (false, true, true, false) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第二十四条　用人单位违反女职工和未成年工特殊保护规定，侵害其合法权益的，由县级以上人民政府劳动和社会保障行政部门责令限期改正，并按照每涉及一人处以三千元以上五千元以下罚款；对女职工或者未成年工造成损害的，应当承担赔偿责任。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_d625ad9909b8_24 := inBand 300000 500000
theorem rule_d625ad9909b8_24 (fen : Nat) :
    check_d625ad9909b8_24 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_d625ad9909b8_24 299999, check_d625ad9909b8_24 300000, check_d625ad9909b8_24 500000, check_d625ad9909b8_24 500001) =
    (false, true, true, false) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第二十六条　用人单位违反有关规定，克扣或者无故拖欠劳动者工资以及支付劳动者工资低于当地最低工资标准的，由县级以上人民政府劳动和社会保障行政部门责令限期支付劳动者应得的工资报酬和相当于应付工资报酬25％的经济补偿，并可以责令支付赔偿金；逾期拒不支付的，按照每涉及一人处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d625ad9909b8_26 := inBand 20000 50000
theorem rule_d625ad9909b8_26 (fen : Nat) :
    check_d625ad9909b8_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d625ad9909b8_26 19999, check_d625ad9909b8_26 20000, check_d625ad9909b8_26 50000, check_d625ad9909b8_26 50001) =
    (false, true, true, false) := by decide

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文
第二十九条　用人单位和就业服务机构有下列行为之一的，由县级以上人民政府劳动和社会保障行政部门处以五千元以上一万元以下罚款；违反治安管理处罚法的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）拒绝或者阻碍劳动和社会保障监察人员依法行使劳动和社会保障监察职权的；
（二）拒绝提供有关资料、证据或者提供虚假资料、出具伪证以及隐匿、毁灭证据的；
（三）拒绝执行劳动和社会保障行政部门下达的劳动和社会保障监察询问通知书或者责令改正文书的；
（四）拒绝接受劳动和社会保障年度审查的；
（五）打击报复举报人或者违反规定条件解除举报人劳动合同的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_d625ad9909b8_29 := inBand 500000 1000000
theorem rule_d625ad9909b8_29 (fen : Nat) :
    check_d625ad9909b8_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_d625ad9909b8_29 499999, check_d625ad9909b8_29 500000, check_d625ad9909b8_29 1000000, check_d625ad9909b8_29 1000001) =
    (false, true, true, false) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第十六条　医务人员在诊疗活动中不得有下列行为：
（一）超出执业范围开展诊疗活动；
（二）违反诊疗规范实施不必要的检查；
（三）违法违规使用诊疗技术、药物和医疗器械；
（四）隐瞒、误导或者夸大病情；
（五）隐匿或者拒绝提供与纠纷有关的病历资料；遗失、伪造、篡改或者违法销毁病历资料；
（六）利用职务之便索要、非法收受财物或者牟取其他不正当利益；
（七）法律、法规、规章和诊疗规范禁止的其他行为。
禁止行为 · 「医务人员在诊疗活动中不得有下列行为：」
-/
def check_fe38963de0b1_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fe38963de0b1_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fe38963de0b1_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fe38963de0b1_16, and_assoc]
example : (check_fe38963de0b1_16 false false false false false false false, check_fe38963de0b1_16 false false false false false false true, check_fe38963de0b1_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第二十条　县级以上人民政府根据实际需要，组织有关单位、社会团体或者其他组织，推选具有医学、法学等专业知识且热心人民调解工作的人员组成医疗纠纷人民调解委员会（以下简称医调委），负责本行政区域内医疗纠纷的人民调解工作。
医调委应当自设立之日起三十个工作日内向所在地县级以上人民政府司法行政部门备案。司法行政部门应当会同卫生健康等部门加强对医调委的监督指导，定期对医疗纠纷人民调解员进行业务培训和工作评估。
医调委可以根据工作需要，聘任一定数量的专（兼）职人民调解员。
医调委调解医疗纠纷，不得收取任何费用。医调委所需经费按照财政、司法行政部门的有关规定执行。
工作日数余量 · 「自设立之日起三十个工作日内」
-/
def check_fe38963de0b1_20 := remaining .workday 30
theorem rule_fe38963de0b1_20 (used : Nat) :
    (∃ r : Int, check_fe38963de0b1_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_fe38963de0b1_20 .workday 29, check_fe38963de0b1_20 .workday 30, check_fe38963de0b1_20 .workday 31, check_fe38963de0b1_20 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第三十三条　医患双方达成调解协议的，应当制作、签订调解书面协议。双方认为有必要的，可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。经人民法院依法确认有效的医疗纠纷人民调解协议书，一方当事人拒绝履行或者未全部履行的，对方当事人可以向人民法院申请强制执行。双方未申请司法确认的，一方当事人拒绝履行或者未全部履行的，对方当事人可以向人民法院提起诉讼。
日数余量 · 「自调解协议生效之日起三十日内」
-/
def check_fe38963de0b1_33 := remaining .day 30
theorem rule_fe38963de0b1_33 (used : Nat) :
    (∃ r : Int, check_fe38963de0b1_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fe38963de0b1_33 .day 29, check_fe38963de0b1_33 .day 30, check_fe38963de0b1_33 .day 31, check_fe38963de0b1_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第三十四条　医患双方申请医疗纠纷行政调解的，应当参照本条例申请医疗纠纷人民调解的规定向医疗纠纷发生地县级人民政府卫生健康主管部门提出申请。
卫生健康主管部门应当自收到申请之日起三个工作日内作出是否受理的决定。医患双方已经向人民法院提起诉讼并且已被受理，或者已经申请医调委调解并且已被受理的，卫生健康主管部门不再受理；已经受理的，终止调解。
工作日数余量 · 「自收到申请之日起三个工作日内」
-/
def check_fe38963de0b1_34 := remaining .workday 3
theorem rule_fe38963de0b1_34 (used : Nat) :
    (∃ r : Int, check_fe38963de0b1_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_fe38963de0b1_34 .workday 2, check_fe38963de0b1_34 .workday 3, check_fe38963de0b1_34 .workday 4, check_fe38963de0b1_34 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第三十五条　卫生健康主管部门应当自调解申请受理之日起三十个工作日内完成调解。需要进行医疗损害鉴定的，鉴定时间不计入调解期限。
经调解达成一致的，医患双方应当签订书面调解协议。超过调解期限未达成调解协议的，视为调解不成。
调解不成、一方不履行或者不完全履行的，当事人可以向人民法院提起诉讼。
工作日数余量 · 「自调解申请受理之日起三十个工作日内」
-/
def check_fe38963de0b1_35 := remaining .workday 30
theorem rule_fe38963de0b1_35 (used : Nat) :
    (∃ r : Int, check_fe38963de0b1_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_fe38963de0b1_35 .workday 29, check_fe38963de0b1_35 .workday 30, check_fe38963de0b1_35 .workday 31, check_fe38963de0b1_35 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第四十一条　医疗损害鉴定机构应当在受理鉴定之日起三十个工作日内完成鉴定并出具鉴定意见书。鉴定事项涉及复杂、疑难或者其他特殊问题的，完成鉴定的时间可以延长，延长时间一般不超过三十个工作日。延长鉴定时间的，应当书面告知委托人。鉴定过程中补充鉴定材料所需时间，不计入鉴定时间。
工作日数余量 · 「三十个工作日内」
-/
def check_fe38963de0b1_41 := remaining .workday 30
theorem rule_fe38963de0b1_41 (used : Nat) :
    (∃ r : Int, check_fe38963de0b1_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_fe38963de0b1_41 .workday 29, check_fe38963de0b1_41 .workday 30, check_fe38963de0b1_41 .workday 31, check_fe38963de0b1_41 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第四十七条　患者及其近亲属以及其他相关人员有下列行为之一，经劝阻无效的，医疗机构应当立即向所在地公安机关报警，并配合公安机关做好调查取证等工作：
（一）聚众占据医疗机构的诊疗、办公场所；
（二）在医疗机构私设灵堂、摆放花圈、焚烧纸钱、悬挂横幅、堵塞大门或者以其他方式扰乱医疗秩序；
（三）在医疗机构的病房、抢救室、重症监护室等场所及医疗机构的公共开放区域违规停放尸体，影响医疗秩序；
（四）公然侮辱、谩骂、诋毁、恐吓医务工作人员，非法限制医务工作人员人身自由，殴打、伤害医务工作人员；
（五）非法占用、故意损毁公私财物；
（六）非法携带枪支、弹药、管制器具或者爆炸性、放射性、毒害性、腐蚀性等危险物品进入医疗机构；
（七）利用媒体散布谣言，故意扰乱公共秩序；
（八）其他扰乱医疗机构正常秩序的行为。
任一情形 · 「患者及其近亲属以及其他相关人员有下列行为之一，经劝阻无效的，医疗机构应当立即向所在地公安机关报警，并配合公安机关做好调查取证等工作：」
-/
def check_fe38963de0b1_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fe38963de0b1_47 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fe38963de0b1_47 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fe38963de0b1_47, and_assoc]
example : (check_fe38963de0b1_47 false false false false false false false false, check_fe38963de0b1_47 false false false false false false false true, check_fe38963de0b1_47 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第五十七条　违反本条例规定，医疗机构及其医务人员有下列情形之一的，由县级以上人民政府卫生健康主管部门责令改正，给予警告，并处一万元以上五万元以下罚款；情节严重的，对直接负责的主管人员和其他直接责任人员给予或者责令给予降低岗位等级或者撤职处分，对有关医务人员可以责令暂停一个月以上六个月以下执业活动；构成犯罪的，依法追究刑事责任：
（一）未按规定制定和实施医疗质量安全管理制度；
（二）未按规定告知患者病情、医疗措施、医疗风险、替代医疗方案等；
（三）开展具有较高医疗风险的诊疗活动，未提前预备应对方案防范突发风险；
（四）未按规定填写、保管病历资料，或者未按规定补记抢救病历；
（五）拒绝为患者提供查阅、复制病历资料服务；
（六）未按规定建立投诉接待制度、明确投诉管理部门或者配备专（兼）职人员；
（七）未按规定封存、保管、启封病历资料和现场实物；
（八）未按规定向卫生健康主管部门报告重大医疗纠纷。
违反本条例规定的其他行为，依照有关法律、行政法规予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fe38963de0b1_57 := inBand 1000000 5000000
theorem rule_fe38963de0b1_57 (fen : Nat) :
    check_fe38963de0b1_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fe38963de0b1_57 999999, check_fe38963de0b1_57 1000000, check_fe38963de0b1_57 5000000, check_fe38963de0b1_57 5000001) =
    (false, true, true, false) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文
第六十二条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_fe38963de0b1_62 := reached 20220701
theorem rule_fe38963de0b1_62 (d : Nat) (h : check_fe38963de0b1_62 d) (later : Nat) (le : d ≤ later) :
    check_fe38963de0b1_62 later := reached_later h le
example : ¬ check_fe38963de0b1_62 20220630 ∧ check_fe38963de0b1_62 20220701 := by
  unfold check_fe38963de0b1_62 reached
  decide

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文
第十三条　禁止实施危害配套工程的工程安全、供水安全和水质安全的下列行为：
（一）侵占、损毁明渠段堤防、护岸；
（二）在管道、暗涵上方地面及其边线两侧向外延伸各五米范围内新建、扩建超过荷载标准的建筑物、构筑物，种植根系深达管道、暗涵埋设部位的植物，堆放超过荷载标准的重物，行驶超过荷载标准的车辆；
（三）侵占、损毁或者擅自使用、操作专用输电线路、专用通信线路以及水文水质监测、水量计量、工程控制、闸门等设施；
（四）在明渠段设置排污（沥）口、游泳、垂钓、滑冰、洗涤、放生等；
（五）倾倒、排放有毒有害水污染物或者固体废物；
（六）移动、覆盖、涂改、损毁标志物等。
禁止行为 · 「禁止实施危害配套工程的工程安全、供水安全和水质安全的下列行为：」
-/
def check_2d3df403292f_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2d3df403292f_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2d3df403292f_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2d3df403292f_13, and_assoc]
example : (check_2d3df403292f_13 false false false false false false, check_2d3df403292f_13 false false false false false true, check_2d3df403292f_13 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文
第十四条　县乡两级人民代表大会的代表总名额经确定后，不再变动。如果由于行政区划变动，或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额，依照本细则第九条的规定重新确定。
依照前款规定，重新确定县乡两级人民代表大会代表名额的情况应当在三十日内按规定备案。
日数余量 · 「三十日内」
-/
def check_8cc259167bfe_14 := remaining .day 30
theorem rule_8cc259167bfe_14 (used : Nat) :
    (∃ r : Int, check_8cc259167bfe_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8cc259167bfe_14 .day 29, check_8cc259167bfe_14 .day 30, check_8cc259167bfe_14 .day 31, check_8cc259167bfe_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第三十七条　经营者违反本条例第十一条、第十七条、第二十六条规定的，没收违法所得，可以根据情节并处罚款：情节轻微的，并处一千元以上一万元以下罚款；情节较重的，并处一万元以上五万元以下罚款。违反本条例第十一条规定，情节严重，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6cd6b81ec9d7_37 := inBand 100000 1000000
theorem rule_6cd6b81ec9d7_37 (fen : Nat) :
    check_6cd6b81ec9d7_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6cd6b81ec9d7_37 99999, check_6cd6b81ec9d7_37 100000, check_6cd6b81ec9d7_37 1000000, check_6cd6b81ec9d7_37 1000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第三十八条　经营者违反本条例第十二条规定的，可以根据情节处以罚款：情节轻微的，处五万元以上十万元以下罚款；情节较重的，处十万元以上十五万元以下罚款；情节严重的，处十五万元以上二十万元以下罚款。对限定他人购买质次价高商品或者接受质次价高服务的，处五万元以上十五万元以下罚款；情节严重的，处十五万元以上二十万元以下罚款。
被指定的经营者借机销售质次价高商品、提供质次价高服务或者滥收费用的，没收违法所得，可并处违法所得一倍以上三倍以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6cd6b81ec9d7_38 := inBand 5000000 10000000
theorem rule_6cd6b81ec9d7_38 (fen : Nat) :
    check_6cd6b81ec9d7_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6cd6b81ec9d7_38 4999999, check_6cd6b81ec9d7_38 5000000, check_6cd6b81ec9d7_38 10000000, check_6cd6b81ec9d7_38 10000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十条　违反本条例第十四条规定的，没收违法所得，可以根据情节并处罚款：情节轻微的并处一万元以上十万元以下罚款；情节较重的，并处十万元以上二十万元以下罚款；情节严重，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_6cd6b81ec9d7_40 := inBand 1000000 10000000
theorem rule_6cd6b81ec9d7_40 (fen : Nat) :
    check_6cd6b81ec9d7_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_6cd6b81ec9d7_40 999999, check_6cd6b81ec9d7_40 1000000, check_6cd6b81ec9d7_40 10000000, check_6cd6b81ec9d7_40 10000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十一条　经营者违反本条例第十六条第一款规定的，可以根据情节处以罚款：违反第（一）、（二）项规定的，处一万元以上五万元以下罚款；违反第（三）、（四）项规定的，处五万元以上十万元以下罚款；违反第（五）项规定的，处十万元以上二十万元以下罚款。
经营者违反本条例第十六条第一款规定，利用广告作虚假宣传的，可以根据情节处以罚款：对虚假广告费用投入额不足五十万元的，处一万元以上五万元以下罚款；对虚假广告费用投放额在五十万元以上不足一百万元的，处五万元以上十万元以下罚款；对虚假广告费用投入额在一百万元以上的，处十万元以上二十万元以下罚款。
广告的代理、设计、制作、发布者，违反本条例第十六条第二款规定的，责令其停止发布，公开更正，没收广告费用，并处广告费用一倍以上五倍以下罚款；情节严重的，依法停止其广告业务；构成犯罪的，依法追究刑事责任。
违反本条例第十六条第三款规定的，责令其公开检讨，没收违法所得，可并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_6cd6b81ec9d7_41 := inBand 500000 5000000
theorem rule_6cd6b81ec9d7_41 (fen : Nat) :
    check_6cd6b81ec9d7_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6cd6b81ec9d7_41 499999, check_6cd6b81ec9d7_41 500000, check_6cd6b81ec9d7_41 5000000, check_6cd6b81ec9d7_41 5000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十二条　违反本条例第十八条规定的，可以根据情节处以罚款：侵权人未获利，也未给被侵权人造成损失的，处一万元以上五万元以下罚款；侵权人未获利，但给被侵权人造成损失的，处五万元以上十万元以下罚款；侵权人已经获利的，没收违法所得，并处十万元以上二十万元以下罚款。给商业秘密权利人造成重大损失，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6cd6b81ec9d7_42 := inBand 1000000 5000000
theorem rule_6cd6b81ec9d7_42 (fen : Nat) :
    check_6cd6b81ec9d7_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6cd6b81ec9d7_42 999999, check_6cd6b81ec9d7_42 1000000, check_6cd6b81ec9d7_42 5000000, check_6cd6b81ec9d7_42 5000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十四条　经营者违反本条例第二十一条规定的，责令纠正搭售行为，收回搭售的商品，退还价款，取消不合理条件，或者没收无法收回的搭售商品的货款，可以根据情节并处罚款：情节轻微的，并处一千元以上三万元以下罚款；情节较重的，并处三万元以上五万元以下罚款；情节严重的，可并处五万元以上十万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_6cd6b81ec9d7_44 := inBand 100000 3000000
theorem rule_6cd6b81ec9d7_44 (fen : Nat) :
    check_6cd6b81ec9d7_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_6cd6b81ec9d7_44 99999, check_6cd6b81ec9d7_44 100000, check_6cd6b81ec9d7_44 3000000, check_6cd6b81ec9d7_44 3000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十六条　经营者违反本条例第二十三条规定的，没收违法所得，可以根据情节并处罚款：情节轻微的，并处一千元以上三万元以下罚款；情节较重的，并处三万元以上十万元以下罚款；情节较重并给他人造成损失的，并处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def check_6cd6b81ec9d7_46 := inBand 100000 3000000
theorem rule_6cd6b81ec9d7_46 (fen : Nat) :
    check_6cd6b81ec9d7_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_6cd6b81ec9d7_46 99999, check_6cd6b81ec9d7_46 100000, check_6cd6b81ec9d7_46 3000000, check_6cd6b81ec9d7_46 3000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十七条　经营者违反本条例第二十四条、第二十五条规定的，其中标无效，可以根据情节处以罚款：对串通投标额不足三十万元的，处一万元以上五万元以下罚款；串通投标额在三十万元以上的，处五万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6cd6b81ec9d7_47 := inBand 1000000 5000000
theorem rule_6cd6b81ec9d7_47 (fen : Nat) :
    check_6cd6b81ec9d7_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6cd6b81ec9d7_47 999999, check_6cd6b81ec9d7_47 1000000, check_6cd6b81ec9d7_47 5000000, check_6cd6b81ec9d7_47 5000001) =
    (false, true, true, false) := by decide

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文
第四十九条　经营者违反本条例第三十二条规定的，可处五百元以上五千元以下罚款；对有关责任人员可视情节处一百元以上一千元以下罚款；拒绝、阻碍监督检查部门工作人员执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_6cd6b81ec9d7_49 := inBand 50000 500000
theorem rule_6cd6b81ec9d7_49 (fen : Nat) :
    check_6cd6b81ec9d7_49 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6cd6b81ec9d7_49 49999, check_6cd6b81ec9d7_49 50000, check_6cd6b81ec9d7_49 500000, check_6cd6b81ec9d7_49 500001) =
    (false, true, true, false) := by decide

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文
第五十七条　违反本条例规定，新建、改建、扩建建设项目和产业园区，未按照规定建设配套节水设施和工业用水回收利用设施、再生水回用管网设施，或者没有达到国家规定的要求，擅自投入使用的，由县级以上人民政府有关部门责令停止使用，限期改正，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_7403c2f65118_57 := inBand 5000000 10000000
theorem rule_7403c2f65118_57 (fen : Nat) :
    check_7403c2f65118_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7403c2f65118_57 4999999, check_7403c2f65118_57 5000000, check_7403c2f65118_57 10000000, check_7403c2f65118_57 10000001) =
    (false, true, true, false) := by decide

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文
第五十九条　违反本条例规定，厨余垃圾产生、收集的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，由县级以上人民政府环境卫生主管部门责令改正，没收违法所得，并处十万元以上一百万元以下罚款；个人有该项行为的，责令改正，没收违法所得，并处一百元以上五百元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_7403c2f65118_59 := inBand 10000000 100000000
theorem rule_7403c2f65118_59 (fen : Nat) :
    check_7403c2f65118_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_7403c2f65118_59 9999999, check_7403c2f65118_59 10000000, check_7403c2f65118_59 100000000, check_7403c2f65118_59 100000001) =
    (false, true, true, false) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第十一条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件备案材料包括备案报告、规范性文件正式文本、起草说明和制定、修改或者废止规范性文件的主要依据及其他参考资料等。采用修改决定的方式修改规范性文件的，应当一并报送修改决定和修改后的正式文本。有公布该规范性文件的公告或者政府令的，还应当报送公告或者政府令。
制定机关应当按照规定的格式标准和要求报送一式五份的纸质备案材料及其电子文本。电子文本应当通过规范性文件备案审查信息平台报送。
日数余量 · 「自公布之日起三十日内」
-/
def check_947ea75fd192_11 := remaining .day 30
theorem rule_947ea75fd192_11 (used : Nat) :
    (∃ r : Int, check_947ea75fd192_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_947ea75fd192_11 .day 29, check_947ea75fd192_11 .day 30, check_947ea75fd192_11 .day 31, check_947ea75fd192_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第十二条　县级以上人民代表大会常务委员会办公厅（室）应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以备案登记。对不属于本条例规定的备案范围的规范性文件，告知制定机关并说明理由。对不符合备案材料格式标准和其他备案要求的，暂缓办理备案登记，并通知制定机关补充报送备案材料或者重新报送备案；制定机关应当自收到通知之日起十日内补充报送备案材料或者重新报送备案。
县级以上人民代表大会常务委员会办公厅（室）应当会同备案审查工作机构对制定机关的报送备案工作进行督促检查。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_947ea75fd192_12 := remaining .day 10
theorem rule_947ea75fd192_12 (used : Nat) :
    (∃ r : Int, check_947ea75fd192_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_947ea75fd192_12 .day 9, check_947ea75fd192_12 .day 10, check_947ea75fd192_12 .day 11, check_947ea75fd192_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第十七条　国家机关、社会组织、企业事业单位和公民提出审查要求、审查建议，应当写明要求或者建议审查的规范性文件的名称、审查的事项和理由、审查要求或者审查建议提出人的基本信息等内容。
审查要求、审查建议的内容不完整的，人民代表大会常务委员会应当自收到审查要求、审查建议之日起十五个工作日内告知审查要求、审查建议提出人补充完整。
对不属于本级人民代表大会常务委员会审查范围的审查建议，应当告知审查建议提出人向有权进行备案审查的机关提出。
工作日数余量 · 「自收到审查要求、审查建议之日起十五个工作日内」
-/
def check_947ea75fd192_17 := remaining .workday 15
theorem rule_947ea75fd192_17 (used : Nat) :
    (∃ r : Int, check_947ea75fd192_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_947ea75fd192_17 .workday 14, check_947ea75fd192_17 .workday 15, check_947ea75fd192_17 .workday 16, check_947ea75fd192_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第十八条　县级以上各级人民代表大会常务委员会应当对审查要求、审查建议进行研究，对涉及的规范性文件进行审查。
县级以上人民代表大会常务委员会办公厅（室）负责接收、登记审查要求，并分送备案审查工作机构、相关专工委进行审查。备案审查工作机构、相关专工委应当自收到审查要求之日起六十日内分别提出初步审查意见。
县级以上人民代表大会常务委员会办公厅（室）负责接收审查建议，并转交备案审查工作机构。备案审查工作机构对审查建议进行登记并审查研究，必要时，根据文件内容，按照职责分工将审查建议送相关专工委进行审查。备案审查工作机构、相关专工委应当自收到审查建议之日起六十日内分别提出初步审查意见。
根据审查要求或者审查建议对规范性文件进行审查，按照本条例第二十九条至第三十五条的规定办理。办理结果应当及时向审查要求或者审查建议提出人反馈。
日数余量 · 「自收到审查要求之日起六十日内」
-/
def check_947ea75fd192_18 := remaining .day 60
theorem rule_947ea75fd192_18 (used : Nat) :
    (∃ r : Int, check_947ea75fd192_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_947ea75fd192_18 .day 59, check_947ea75fd192_18 .day 60, check_947ea75fd192_18 .day 61, check_947ea75fd192_18 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第三十条　审查认为规范性文件存在本条例第二十五条所列情形的，备案审查工作机构可以与制定机关沟通，要求其修改或者废止该规范性文件。
制定机关同意修改或者废止规范性文件的，应当制定修改或者废止的计划，并书面反馈备案审查工作机构。
制定机关不同意修改或者废止规范性文件的，由人民代表大会常务委员会办公厅（室）向制定机关提出书面审查意见，要求制定机关自行修改或者废止该规范性文件。制定机关应当自收到书面审查意见后六十日内向人民代表大会常务委员会办公厅（室）书面反馈处理意见。
日数余量 · 「六十日内」
-/
def check_947ea75fd192_30 := remaining .day 60
theorem rule_947ea75fd192_30 (used : Nat) :
    (∃ r : Int, check_947ea75fd192_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_947ea75fd192_30 .day 59, check_947ea75fd192_30 .day 60, check_947ea75fd192_30 .day 61, check_947ea75fd192_30 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第四十一条　县级以上各级人民代表大会常务委员会年度工作要点、监督计划等应当对备案审查工作作出安排。
备案审查工作机构应当每年向本级人民代表大会常务委员会报告备案审查工作情况，由常务委员会会议审议。备案审查工作报告应当在常务委员会公报和门户网站上公开。
设区的市、县级人民代表大会常务委员会应当自备案审查工作报告审议结束之日起三十日内将备案审查工作报告以及听取和审议工作报告的情况，书面报送上一级人民代表大会常务委员会。
日数余量 · 「自备案审查工作报告审议结束之日起三十日内」
-/
def check_947ea75fd192_41 := remaining .day 30
theorem rule_947ea75fd192_41 (used : Nat) :
    (∃ r : Int, check_947ea75fd192_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_947ea75fd192_41 .day 29, check_947ea75fd192_41 .day 30, check_947ea75fd192_41 .day 31, check_947ea75fd192_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文
第四十五条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_947ea75fd192_45 := reached 20241101
theorem rule_947ea75fd192_45 (d : Nat) (h : check_947ea75fd192_45 d) (later : Nat) (le : d ≤ later) :
    check_947ea75fd192_45 later := reached_later h le
example : ¬ check_947ea75fd192_45 20241031 ∧ check_947ea75fd192_45 20241101 := by
  unfold check_947ea75fd192_45 reached
  decide

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文
第三十四条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_c6ceb3512dff_34 := reached 20261001
theorem rule_c6ceb3512dff_34 (d : Nat) (h : check_c6ceb3512dff_34 d) (later : Nat) (le : d ≤ later) :
    check_c6ceb3512dff_34 later := reached_later h le
example : ¬ check_c6ceb3512dff_34 20260930 ∧ check_c6ceb3512dff_34 20261001 := by
  unfold check_c6ceb3512dff_34 reached
  decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第九条　商品条码注册的初审由省人民政府技术监督部门负责。省人民政府技术监督部门应当自接到商品条码注册申请之日起五个工作日内，对初审合格的申请报送国家有关部门审批。
工作日数余量 · 「自接到商品条码注册申请之日起五个工作日内」
-/
def check_a64179e8574b_9 := remaining .workday 5
theorem rule_a64179e8574b_9 (used : Nat) :
    (∃ r : Int, check_a64179e8574b_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a64179e8574b_9 .workday 4, check_a64179e8574b_9 .workday 5, check_a64179e8574b_9 .workday 6, check_a64179e8574b_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第十六条　单位和个人接受委托加工产品并使用委托人注册的商品条码的，应当自合同签订之日起三十日内，持委托人的商品条码注册证书和合同文本向省人民政府技术监督部门备案。
日数余量 · 「自合同签订之日起三十日内」
-/
def check_a64179e8574b_16 := remaining .day 30
theorem rule_a64179e8574b_16 (used : Nat) :
    (∃ r : Int, check_a64179e8574b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a64179e8574b_16 .day 29, check_a64179e8574b_16 .day 30, check_a64179e8574b_16 .day 31, check_a64179e8574b_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文
第二十一条　取得商品条码印刷资格认可证书应当具备下列条件：
（一）有保证商品条码印刷质量的技术设备；
（二）有对商品条码质量进行检测的技术手段和技术人员，或者已经委托具有相应检测能力的单位代为检测；
（三）有健全的质量管理制度；
（四）法律、法规规定的其他条件。
全部条件 · 「取得商品条码印刷资格认可证书应当具备下列条件：」
-/
def check_a64179e8574b_21 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_a64179e8574b_21 (x1 x2 x3 x4 : Bool) :
    check_a64179e8574b_21 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_a64179e8574b_21, and_assoc]
example : (check_a64179e8574b_21 true true true true, check_a64179e8574b_21 true true true false, check_a64179e8574b_21 false true true true) =
    (true, false, false) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文
第六十五条　生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门违反本条例规定，有下列行为之一，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的直接责任人员依法给予处分：
（一）未依法作出行政许可或者办理批准文件的；
（二）对违法行为进行包庇的；
（三）未依法查封、扣押的；
（四）发现违法行为或者接到对违法行为的举报后未予查处的；
（五）有其他滥用职权、玩忽职守、徇私舞弊等违法行为的。
任一情形 · 「生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门违反本条例规定，有下列行为之一，由本级人民政府或者上级人民政府有关部门责令改正，对负有责任的直接责任人员依法给予处分：」
-/
def check_9283ed4b6456_65 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9283ed4b6456_65 (x1 x2 x3 x4 x5 : Bool) :
    check_9283ed4b6456_65 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9283ed4b6456_65, and_assoc]
example : (check_9283ed4b6456_65 false false false false false, check_9283ed4b6456_65 false false false false true, check_9283ed4b6456_65 true false false false false) =
    (false, true, true) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文
第六十六条　违反本条例规定，产生工业固体废物的单位，未建立工业固体废物管理台账并如实记录的，由生态环境主管部门责令改正，拒不改正的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_9283ed4b6456_66 := inBand 5000000 20000000
theorem rule_9283ed4b6456_66 (fen : Nat) :
    check_9283ed4b6456_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9283ed4b6456_66 4999999, check_9283ed4b6456_66 5000000, check_9283ed4b6456_66 20000000, check_9283ed4b6456_66 20000001) =
    (false, true, true, false) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文
第六十八条　违反本条例规定，工程施工单位擅自倾倒、丢弃、遗撒、焚烧、抛撒或者堆放工程施工过程中产生的建筑垃圾的，由环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_9283ed4b6456_68 := inBand 10000000 100000000
theorem rule_9283ed4b6456_68 (fen : Nat) :
    check_9283ed4b6456_68 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_9283ed4b6456_68 9999999, check_9283ed4b6456_68 10000000, check_9283ed4b6456_68 100000000, check_9283ed4b6456_68 100000001) =
    (false, true, true, false) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文
第六十九条　违反本条例规定，企业事业单位无许可证从事收集、贮存、利用、处置危险废物经营活动的，由生态环境主管部门责令改正，没收违法所得，对收集、贮存危险废物经营活动并处二十万元以上一百万元以下的罚款，对利用、处置危险废物经营活动并处一百万元以上五百万元以下的罚款，并报经有批准权的人民政府批准，责令停业、关闭；对法定代表人、主要负责人、直接负责的主管人员和其他责任人员，处十万元以上一百万元以下的罚款。
企业事业单位未按照许可证规定从事收集、贮存、利用、处置危险废物经营活动的，由生态环境主管部门责令改正，没收违法所得，限制生产、停产整治，对收集、贮存危险废物经营活动并处十万元以上五十万元以下的罚款，对利用、处置危险废物经营活动并处五十万元以上二百万元以下的罚款；对法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员，处五万元以上五十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭，由发证机关吊销许可证。
其他生产经营者有前两款违法情形的，由生态环境主管部门责令改正，没收违法所得，并处二万元以上十万元以下的罚款；情节严重的，并处十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_9283ed4b6456_69 := inBand 20000000 100000000
theorem rule_9283ed4b6456_69 (fen : Nat) :
    check_9283ed4b6456_69 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_9283ed4b6456_69 19999999, check_9283ed4b6456_69 20000000, check_9283ed4b6456_69 100000000, check_9283ed4b6456_69 100000001) =
    (false, true, true, false) := by decide

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文
第七十条　违反本条例规定，医疗废物集中处置单位拒绝接收符合接收条件的医疗废物的，由卫生健康或者生态环境主管部门按照各自职责责令限期改正，给予警告，可以并处五千元以下的罚款；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_9283ed4b6456_70 := inBand 500000 3000000
theorem rule_9283ed4b6456_70 (fen : Nat) :
    check_9283ed4b6456_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9283ed4b6456_70 499999, check_9283ed4b6456_70 500000, check_9283ed4b6456_70 3000000, check_9283ed4b6456_70 3000001) =
    (false, true, true, false) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文
第五十七条　违反本条例规定，水污染物排放总量超过总量控制指标的，由县级以上人民政府环境保护行政主管部门按照权限责令限期治理，处应缴纳排污费数额三倍以上五倍以下罚款。
限期治理期间，由环境保护行政主管部门责令限制生产、限制排放或者停产整治。
在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，处二十万元以上五十万元以下罚款；逾期不拆除的，依法强制拆除，处五十万元以上一百万元以下罚款，并可以责令停产整顿。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_205d0eab00a0_57 := inBand 20000000 50000000
theorem rule_205d0eab00a0_57 (fen : Nat) :
    check_205d0eab00a0_57 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_205d0eab00a0_57 19999999, check_205d0eab00a0_57 20000000, check_205d0eab00a0_57 50000000, check_205d0eab00a0_57 50000001) =
    (false, true, true, false) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文
第五十九条　违反本条例规定，非法占用耕地的，由县级以上人民政府土地行政主管部门责令改正或者治理，恢复原种植条件，处占用耕地开垦费一倍以上二倍以下罚款。
违反本条例规定，向耕地排放或者倾倒有害废水、废气、固体废弃物的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，限期排除危害、恢复原状，并承担赔偿责任；造成耕地严重损害的，按照耕地受损面积，处每亩十万元以上三十万元以下罚款；拒不改正的，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_205d0eab00a0_59 := inBand 10000000 30000000
theorem rule_205d0eab00a0_59 (fen : Nat) :
    check_205d0eab00a0_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_205d0eab00a0_59 9999999, check_205d0eab00a0_59 10000000, check_205d0eab00a0_59 30000000, check_205d0eab00a0_59 30000001) =
    (false, true, true, false) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文
第六十条　违反本条例规定，未经批准擅自占用、围垦、填埋或者排干湿地的，由县级以上人民政府有关部门责令限期改正、恢复原状，并按照占用湿地的面积，处每亩十万元以上二十万元以下罚款。
擅自在湿地内采砂、取土的，责令限期改正、恢复原状，处三万元以上五万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款。
向湿地违法排污的，由县级以上人民政府环境保护行政主管部门责令限期治理，处应缴纳排污费数额三倍以上五倍以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_205d0eab00a0_60 := inBand 10000000 20000000
theorem rule_205d0eab00a0_60 (fen : Nat) :
    check_205d0eab00a0_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_205d0eab00a0_60 9999999, check_205d0eab00a0_60 10000000, check_205d0eab00a0_60 20000000, check_205d0eab00a0_60 20000001) =
    (false, true, true, false) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文
第六十二条　违反本条例规定，违法向海域排放陆源污染物的，由县级以上人民政府环境保护行政主管部门责令改正，并处十万元以上二十万元以下罚款。
违反本条例规定，在海洋自然保护区、重要渔业水域、海滨风景名胜区和其他需要特别保护的区域新建入海排污口的，由县级以上人民政府环境保护行政主管部门责令关闭，并处五万元以上十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_205d0eab00a0_62 := inBand 10000000 20000000
theorem rule_205d0eab00a0_62 (fen : Nat) :
    check_205d0eab00a0_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_205d0eab00a0_62 9999999, check_205d0eab00a0_62 10000000, check_205d0eab00a0_62 20000000, check_205d0eab00a0_62 20000001) =
    (false, true, true, false) := by decide

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文
第二十一条　省人民代表大会财政经济委员会对计划草案和计划报告初步审查后，形成初步审查意见，送省人民政府发展改革部门研究处理。省人民政府发展改革部门应当自收到省人民代表大会财政经济委员会的初步审查意见后十五日内书面反馈研究处理情况。
日数余量 · 「十五日内」
-/
def check_d0deee9a156b_21 := remaining .day 15
theorem rule_d0deee9a156b_21 (used : Nat) :
    (∃ r : Int, check_d0deee9a156b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d0deee9a156b_21 .day 14, check_d0deee9a156b_21 .day 15, check_d0deee9a156b_21 .day 16, check_d0deee9a156b_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第三十七条　征收土地申请经依法批准后，县级以上人民政府应当在收到征收土地批准文件之日起十五个工作日内，在拟征收土地所在的乡镇（街道）和村（社区）、村民小组范围内发布土地征收公告，公告时间不少于五个工作日。
对个别未达成征地补偿安置协议的，设区的市、县（市）人民政府应当依据征地补偿安置方案和补偿登记结果作出征地补偿安置决定。
征收土地预公告、征地补偿安置公告以及征收土地公告的内容，依照法律、法规的规定执行。
工作日数余量 · 「十五个工作日内」
-/
def check_ee9f3207d4c1_37 := remaining .workday 15
theorem rule_ee9f3207d4c1_37 (used : Nat) :
    (∃ r : Int, check_ee9f3207d4c1_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ee9f3207d4c1_37 .workday 14, check_ee9f3207d4c1_37 .workday 15, check_ee9f3207d4c1_37 .workday 16, check_ee9f3207d4c1_37 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第四十八条　国土空间规划确定为工业、商业等经营性用
途，并已依法办理土地所有权登记的集体经营性建设用地，土地所有权人可以通过出让、出租等方式，交由单位或者个人在一定年限内有偿使用。
土地所有权人应当编制集体经营性建设用地出让、出租等方案，载明土地界址、面积、用途、规划条件、产业准入和生态环境保护要求、使用期限、交易方式、入市价格及集体收益分配安排等内容，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意后形成书面意见，在出让、出租前不少于十个工作日报设区的市、县（市）人民政府。设区的市、县（市）人民政府认为该方案不符合规划条件或者产业准入和生态环境保护要求等，应当在收到方案后五个工作日内提出修改意见。土地所有权人应当按照设区的市、县（市）人民政府的意见进行修改。
工作日数余量 · 「五个工作日内」
-/
def check_ee9f3207d4c1_48 := remaining .workday 5
theorem rule_ee9f3207d4c1_48 (used : Nat) :
    (∃ r : Int, check_ee9f3207d4c1_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ee9f3207d4c1_48 .workday 4, check_ee9f3207d4c1_48 .workday 5, check_ee9f3207d4c1_48 .workday 6, check_ee9f3207d4c1_48 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第五十四条　农村村民申请宅基地，有下列情形之一的，不予批准：
（一）年龄未满十八周岁的；
（二）原有宅基地能够解决分户需要的；
（三）出卖、出租、赠与住宅的。
任一情形 · 「农村村民申请宅基地，有下列情形之一的，不予批准：」
-/
def check_ee9f3207d4c1_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ee9f3207d4c1_54 (x1 x2 x3 : Bool) :
    check_ee9f3207d4c1_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ee9f3207d4c1_54, and_assoc]
example : (check_ee9f3207d4c1_54 false false false, check_ee9f3207d4c1_54 false false true, check_ee9f3207d4c1_54 true false false) =
    (false, true, true) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第六十八条　未经批准或者采取欺骗手段骗取批准，非法占用土地的，由县级以上人民政府自然资源主管部门责令退还非法占用的土地，对违反国土空间规划擅自将农用地改为建设用地的，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状，对符合国土空间规划的，没收在非法占用的土地上新建的建筑物和其他设施，可以并处非法占用土地每平方米一百元以上一千元以下罚款；对非法占用土地单位的直接负责主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
超过批准的数量占用土地，多占的土地以非法占用土地论处。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_ee9f3207d4c1_68 := inBand 10000 100000
theorem rule_ee9f3207d4c1_68 (fen : Nat) :
    check_ee9f3207d4c1_68 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_ee9f3207d4c1_68 9999, check_ee9f3207d4c1_68 10000, check_ee9f3207d4c1_68 100000, check_ee9f3207d4c1_68 100001) =
    (false, true, true, false) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第六十九条　县级以上人民政府自然资源主管部门没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的,应当于九十日内交由本级人民政府或者其指定的部门依法管理和处置。
日数余量 · 「九十日内」
-/
def check_ee9f3207d4c1_69 := remaining .day 90
theorem rule_ee9f3207d4c1_69 (used : Nat) :
    (∃ r : Int, check_ee9f3207d4c1_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_ee9f3207d4c1_69 .day 89, check_ee9f3207d4c1_69 .day 90, check_ee9f3207d4c1_69 .day 91, check_ee9f3207d4c1_69 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文
第七十三条　本条例自2022年6月1日起施行。
施行日 · 「本条例自2022年6月1日起施行。」
-/
def check_ee9f3207d4c1_73 := reached 20220601
theorem rule_ee9f3207d4c1_73 (d : Nat) (h : check_ee9f3207d4c1_73 d) (later : Nat) (le : d ≤ later) :
    check_ee9f3207d4c1_73 later := reached_later h le
example : ¬ check_ee9f3207d4c1_73 20220531 ∧ check_ee9f3207d4c1_73 20220601 := by
  unfold check_ee9f3207d4c1_73 reached
  decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文
第七十五条　违反本条例规定，向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等的，由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款，并可以依法将案件移送公安机关，由公安机关对直接负责的主管人员和其他直接责任人员处以五日以上十五日以下拘留；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_81c1a6dd6b79_75 := inBand 10000000 50000000
theorem rule_81c1a6dd6b79_75 (fen : Nat) :
    check_81c1a6dd6b79_75 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_81c1a6dd6b79_75 9999999, check_81c1a6dd6b79_75 10000000, check_81c1a6dd6b79_75 50000000, check_81c1a6dd6b79_75 50000001) =
    (false, true, true, false) := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文
第七十六条　违反本条例规定，农业投入品生产者、销售者、使用者未按照规定及时回收肥料等农业投入品的包装废弃物或者农用薄膜，或者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由农业农村主管部门责令改正，处一万元以上十万元以下的罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_81c1a6dd6b79_76 := inBand 1000000 10000000
theorem rule_81c1a6dd6b79_76 (fen : Nat) :
    check_81c1a6dd6b79_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_81c1a6dd6b79_76 999999, check_81c1a6dd6b79_76 1000000, check_81c1a6dd6b79_76 10000000, check_81c1a6dd6b79_76 10000001) =
    (false, true, true, false) := by decide

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文
第二十一条　有下列情形之一的，省人民政府水行政主管部门不予批准取用地下水，并书面告知申请人不予批准的理由和依据：
（一）不符合国家、本省产业政策的；
（二）列入国家产业结构调整指导目录中淘汰类的；
（三）高耗水产业项目或者产品不符合行业用水定额标准的；
（四）城镇公共供水管网能够满足用水需要的；
（五）在地下水禁止开采区取用地下水的；
（六）取水许可总量已经达到取用水总量控制指标的地区增加取水量的；
（七）取水可能对水功能区水域使用功能或者对社会公共利益产生重大损害的；
（八）南水北调受水区内按照分配的供水指标和规定的用途能够满足用水需要的；
（九）水资源紧缺、生态脆弱等地区开荒垦殖扩大种植面积的；
（十）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，省人民政府水行政主管部门不予批准取用地下水，并书面告知申请人不予批准的理由和依据：」
-/
def check_128de23a49b2_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_128de23a49b2_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_128de23a49b2_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_128de23a49b2_21, and_assoc]
example : (check_128de23a49b2_21 false false false false false false false false false false, check_128de23a49b2_21 false false false false false false false false false true, check_128de23a49b2_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第八十条　地方性法规、自治条例和单行条例、规章应当在公布后的三十日内依照下列规定报有关机关备案：
（一）省人民代表大会及其常务委员会制定和批准的地方性法规、自治条例和单行条例，由省人民代表大会常务委员会办公厅报全国人民代表大会常务委员会和国务院备案；自治条例、单行条例报送备案时，应当说明对法律、行政法规、地方性法规作出变通的情况；
（二）省人民政府制定的规章应当同时报国务院和省人民代表大会常务委员会备案；设区的市的人民政府制定的规章，应当同时报国务院和省人民代表大会常务委员会、省人民政府以及本级人民代表大会常务委员会备案；
（三）根据授权制定的法规应当报授权决定规定的机关备案。
日数余量 · 「三十日内」
-/
def check_acb76ce5812d_80 := remaining .day 30
theorem rule_acb76ce5812d_80 (used : Nat) :
    (∃ r : Int, check_acb76ce5812d_80 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_acb76ce5812d_80 .day 29, check_acb76ce5812d_80 .day 30, check_acb76ce5812d_80 .day 31, check_acb76ce5812d_80 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第八十五条　有下列情形之一的，应当进行地方性法规清理：
（一）全国人民代表大会常务委员会、国务院明确要求进行法规清理的；
（二）全国人民代表大会及其常务委员会、国务院制定、修改或者废止法律、行政法规，需要修改或者废止有关地方性法规的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应情形的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他原因需要进行清理的。
任一情形 · 「有下列情形之一的，应当进行地方性法规清理：」
-/
def check_acb76ce5812d_85 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_acb76ce5812d_85 (x1 x2 x3 x4 x5 : Bool) :
    check_acb76ce5812d_85 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_acb76ce5812d_85, and_assoc]
example : (check_acb76ce5812d_85 false false false false false, check_acb76ce5812d_85 false false false false true, check_acb76ce5812d_85 true false false false false) =
    (false, true, true) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文
第八十九条　省人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估，并将地方性法规制度的科学性、规定的可操作性、执行的有效性等评估情况向省人民代表大会常务委员会报告。
地方性法规规定的有关主管部门应当在制定、修改的地方性法规实施满两年之日起九十日内，向省人民代表大会常务委员会书面报告地方性法规的实施情况。
省人民代表大会专门委员会和常务委员会有关工作机构在组织实施常务委员会执法检查中，发现地方性法规需要修改和完善的，应当提出意见和建议。
日数余量 · 「九十日内」
-/
def check_acb76ce5812d_89 := remaining .day 90
theorem rule_acb76ce5812d_89 (used : Nat) :
    (∃ r : Int, check_acb76ce5812d_89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_acb76ce5812d_89 .day 89, check_acb76ce5812d_89 .day 90, check_acb76ce5812d_89 .day 91, check_acb76ce5812d_89 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第十四条　申请设立小额贷款公司，应当依照有关法律法规规定经注册地县级人民政府审查，向注册地设区的市人民政府申请办理经营许可手续。
申请小额贷款公司经营许可应当具备下列条件：
（一）一次性实缴货币资本不低于人民币五千万元；
（二）发起人为具备法人资格的企业，具备连续三年以上盈利业绩和良好的诚信记录；
（三）股东出资资金为自有资金；
（四）董事、监事、高级管理人员具备履行职责所需的专业能力和良好的诚信记录；
（五）有健全的业务操作规范和内部控制、风险管理制度，有适合经营要求的软件交易系统和硬件设施；
（六）法律、行政法规规定的其他条件。
全部条件 · 「申请小额贷款公司经营许可应当具备下列条件：」
-/
def check_62e00ae2e86d_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_62e00ae2e86d_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_62e00ae2e86d_14 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_62e00ae2e86d_14, and_assoc]
example : (check_62e00ae2e86d_14 true true true true true true, check_62e00ae2e86d_14 true true true true true false, check_62e00ae2e86d_14 false true true true true true) =
    (true, false, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第十八条　各类交易场所实行投资者准入管理制度，注册地、实际经营地和服务器所在地应当保持一致，建立互联互通和统一结算平台，并不得有下列行为：
（一）将投资权益拆分为等份额公开发行；
（二）将投资权益按照标准化交易单位持续挂牌交易；
（三）采取集中竞价、连续竞价、电子撮合、匿名交易、做市商等集中交易方式进行交易；
（四）以集中交易方式进行标准化合约交易；
（五）开展分散式柜台交易模式和类似证券发行上市的现货发售模式；
（六）开展贵金属、保险、信贷交易；
（七）权益持有人累计超过二百人；
（八）法律、行政法规禁止的其他行为。
禁止行为 · 「各类交易场所实行投资者准入管理制度，注册地、实际经营地和服务器所在地应当保持一致，建立互联互通和统一结算平台，并不得有下列行为：」
-/
def check_62e00ae2e86d_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_62e00ae2e86d_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_62e00ae2e86d_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_62e00ae2e86d_18, and_assoc]
example : (check_62e00ae2e86d_18 false false false false false false false false, check_62e00ae2e86d_18 false false false false false false false true, check_62e00ae2e86d_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第三十六条　违反本条例规定，由地方金融监管机构按照下列规定处理；构成犯罪的，依法追究刑事责任：
（一）未与客户签订合法规范的交易合同的，责令限期改正；逾期不改正的，责令停业整顿，并处二万元以上五万元以下的罚款；
（二）未如实向投资者和客户提示投资风险，披露可能影响其决策的信息的，责令限期改正；逾期不改正的，责令停业整顿，并处三万元以上十万元以下的罚款；
（三）进行内幕交易、操纵市场等违法活动的，责令停业整顿，并处十万元以上三十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_62e00ae2e86d_36 := inBand 2000000 5000000
theorem rule_62e00ae2e86d_36 (fen : Nat) :
    check_62e00ae2e86d_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_62e00ae2e86d_36 1999999, check_62e00ae2e86d_36 2000000, check_62e00ae2e86d_36 5000000, check_62e00ae2e86d_36 5000001) =
    (false, true, true, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第三十七条　违反本条例规定，有下列情形之一的，责令停止相关业务，没收违法所得；没有违法所得或者违法所得不足五万元的，并处五万元以上十万元以下的罚款；违法所得在五万元以上的，责令停业整顿，并处违法所得三倍以上五倍以下的罚款；构成犯罪的依法追究刑事责任：
（一）小额贷款公司未取得经营许可擅自开展经营业务的，由所在地设区的市地方金融监管机构处罚；
（二）未经批准擅自设立各类交易场所，从事或者变相从事权益类交易、大宗商品中远期交易以及其他标准化合约交易业务的，由省地方金融监管机构处罚；
（三）各类交易场所开展未经批准的交易模式、交易品种的，由省地方金融监管机构处罚；
（四）地方金融控股企业未经批准在本省行政区域内对金融机构和地方金融组织开展股权投资、企业和资产并购业务的，由省地方金融监管机构处罚。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_62e00ae2e86d_37 := inBand 5000000 10000000
theorem rule_62e00ae2e86d_37 (fen : Nat) :
    check_62e00ae2e86d_37 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_62e00ae2e86d_37 4999999, check_62e00ae2e86d_37 5000000, check_62e00ae2e86d_37 10000000, check_62e00ae2e86d_37 10000001) =
    (false, true, true, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第三十八条　违反本条例第十八条规定的，由地方金融监管机构责令限期改正，没收违法所得；没有违法所得或者违法所得不足五十万元的，并处五十万元以上一百五十万元以下的罚款；违法所得五十万元以上的，并处违法所得三倍以上五倍以下的罚款；逾期不改正的，责令停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百五十万元以下的罚款」
-/
def check_62e00ae2e86d_38 := inBand 50000000 150000000
theorem rule_62e00ae2e86d_38 (fen : Nat) :
    check_62e00ae2e86d_38 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 100000000 :=
  offset_iff 50000000 150000000 fen (by decide)
example : (check_62e00ae2e86d_38 49999999, check_62e00ae2e86d_38 50000000, check_62e00ae2e86d_38 150000000, check_62e00ae2e86d_38 150000001) =
    (false, true, true, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第三十九条　违反本条例规定，各类交易场所发生注册资本变更、合并、分立、股权变更以及业务范围变更等重大事项，未按照设立审批流程办理相关变更手续的，由省地方金融监管机构责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
违反本条例规定，小额贷款公司等其他地方金融组织备案虚假信息或者隐瞒重要事实的，由地方金融监管机构责令限期改正；逾期不改正的，处三万元以上五万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_62e00ae2e86d_39 := inBand 1000000 3000000
theorem rule_62e00ae2e86d_39 (fen : Nat) :
    check_62e00ae2e86d_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_62e00ae2e86d_39 999999, check_62e00ae2e86d_39 1000000, check_62e00ae2e86d_39 3000000, check_62e00ae2e86d_39 3000001) =
    (false, true, true, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第四十条　违反本条例规定，地方金融组织拒绝执行暂停相关业务监管措施的，由地方金融监管机构责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处五万元以上十万元以下的罚款；逾期不改正造成重大金融风险的，处十万元以上三十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_62e00ae2e86d_40 := inBand 5000000 10000000
theorem rule_62e00ae2e86d_40 (fen : Nat) :
    check_62e00ae2e86d_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_62e00ae2e86d_40 4999999, check_62e00ae2e86d_40 5000000, check_62e00ae2e86d_40 10000000, check_62e00ae2e86d_40 10000001) =
    (false, true, true, false) := by decide

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文
第四十四条　本条例自2018年5月1日起施行。
施行日 · 「本条例自2018年5月1日起施行。」
-/
def check_62e00ae2e86d_44 := reached 20180501
theorem rule_62e00ae2e86d_44 (d : Nat) (h : check_62e00ae2e86d_44 d) (later : Nat) (le : d ≤ later) :
    check_62e00ae2e86d_44 later := reached_later h le
example : ¬ check_62e00ae2e86d_44 20180430 ∧ check_62e00ae2e86d_44 20180501 := by
  unfold check_62e00ae2e86d_44 reached
  decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文
第二十条　从事地方铁路运输营业应当取得省铁路管理机构核发的地方铁路运输营业许可证。申请地方铁路运输营业许可证，应当具备下列条件：
（一）有与其经营业务相适应并经检测合格的运输设施、设备；
（二）有健全的安全生产管理制度和管理机构。
全部条件 · 「申请地方铁路运输营业许可证，应当具备下列条件：」
-/
def check_7f664a7cd69b_20 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_7f664a7cd69b_20 (x1 x2 : Bool) :
    check_7f664a7cd69b_20 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_7f664a7cd69b_20]
example : (check_7f664a7cd69b_20 true true, check_7f664a7cd69b_20 true false, check_7f664a7cd69b_20 false true) =
    (true, false, false) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文
第二十二条　省铁路管理机构接到从事地方铁路运输营业的申请后，应当自受理申请之日起二十日内作出行政许可决定。二十日内不能作出决定的，经省铁路管理机构负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。准予许可的，依照法定程序向申请人颁发地方铁路运输营业许可证。不予许可的，依照法定程序书面通知申请人并说明理由。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_7f664a7cd69b_22 := remaining .day 20
theorem rule_7f664a7cd69b_22 (used : Nat) :
    (∃ r : Int, check_7f664a7cd69b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_7f664a7cd69b_22 .day 19, check_7f664a7cd69b_22 .day 20, check_7f664a7cd69b_22 .day 21, check_7f664a7cd69b_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文
第二十三条　地方铁路运输营业许可证的有效期为三年。地方铁路运输企业需要延续有效期的，应当在有效期届满三十日前向省铁路管理机构提出申请。省铁路管理机构应当根据地方铁路运输企业的申请，在有效期届满前依法作出是否准予延续的书面决定。逾期未作决定的，视为准予延续。
地方铁路运输企业需要变更地方铁路运输营业许可事项的，应当向省铁路管理机构提出申请。省铁路管理机构自受理申请之日起二十日内，对于符合法定条件的，应当依法办理变更手续。对于不符合法定条件的，应当书面通知申请人并说明理由。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_7f664a7cd69b_23 := remaining .day 20
theorem rule_7f664a7cd69b_23 (used : Nat) :
    (∃ r : Int, check_7f664a7cd69b_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_7f664a7cd69b_23 .day 19, check_7f664a7cd69b_23 .day 20, check_7f664a7cd69b_23 .day 21, check_7f664a7cd69b_23 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文
第四十条　违反本条例第十五条规定，未按照国家有关规定办理工程质量监督手续的，由省铁路管理机构责令改正，并处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_7f664a7cd69b_40 := inBand 20000000 50000000
theorem rule_7f664a7cd69b_40 (fen : Nat) :
    check_7f664a7cd69b_40 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_7f664a7cd69b_40 19999999, check_7f664a7cd69b_40 20000000, check_7f664a7cd69b_40 50000000, check_7f664a7cd69b_40 50000001) =
    (false, true, true, false) := by decide

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文
第四十二条　违反本条例第二十条规定，未取得地方铁路运输营业许可证擅自营业的，由省铁路管理机构责令停止运输营业，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7f664a7cd69b_42 := inBand 5000000 10000000
theorem rule_7f664a7cd69b_42 (fen : Nat) :
    check_7f664a7cd69b_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7f664a7cd69b_42 4999999, check_7f664a7cd69b_42 5000000, check_7f664a7cd69b_42 10000000, check_7f664a7cd69b_42 10000001) =
    (false, true, true, false) := by decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文
第十条　地热资源勘查工程结束，探矿权人应当报请省人民政府地质矿产行政主管部门组织验收。省人民政府地质矿产行政主管部门应当自验收合格之日起十五日内，签发地热资源勘查工程验收评定书。探矿权人对经确认没有开采利用价值的地热勘查工程井孔，应当按照省人民政府地质矿产行政主管部门批准的方案，在县级以上人民政府地质矿产行政主管部门的监督下及时予以封闭，恢复地热勘查工程占用场地的原貌。
日数余量 · 「自验收合格之日起十五日内」
-/
def check_a3371e1abf57_10 := remaining .day 15
theorem rule_a3371e1abf57_10 (used : Nat) :
    (∃ r : Int, check_a3371e1abf57_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a3371e1abf57_10 .day 14, check_a3371e1abf57_10 .day 15, check_a3371e1abf57_10 .day 16, check_a3371e1abf57_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文
第二十二条　地热井报废或者停止开采后，采矿权人应当在30日内向原批准机关办理采矿权注销手续并向水行政主管部门备案。
经地质矿产行政主管部门检查确认没有利用价值的地热井井孔，采矿权人应当按规定封闭。
日数余量 · 「30日内」
-/
def check_a3371e1abf57_22 := remaining .day 30
theorem rule_a3371e1abf57_22 (used : Nat) :
    (∃ r : Int, check_a3371e1abf57_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a3371e1abf57_22 .day 29, check_a3371e1abf57_22 .day 30, check_a3371e1abf57_22 .day 31, check_a3371e1abf57_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文
第二十五条　探矿权人、采矿权人有下列行为之一的，由县级以上人民政府地质矿产行政主管部门予以警告，责令限期改正，并可处以一万元以上五万元以下的罚款；情节严重的，由省人民政府地质矿产行政主管部门吊销勘查许可证、采矿许可证：
（一）对经地质矿产行政主管部门检查确认没有利用价值的勘查施工井孔和报废地热井井孔，未按规定封闭的；
（二）开采利用地热资源未配置开采计量装置和节能节水设施的；
（三）未按批准的井位、热储层勘查、开采地热资源的；
（四）未按期将监测资料和实际开采量备案的；
（五）地质环境影响评估报告和环境保护与综合治理方案内容不实的；
（六）不按回灌方案实施回灌的；
（七）利用不符合回灌标准的水回灌地热田的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_a3371e1abf57_25 := inBand 1000000 5000000
theorem rule_a3371e1abf57_25 (fen : Nat) :
    check_a3371e1abf57_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3371e1abf57_25 999999, check_a3371e1abf57_25 1000000, check_a3371e1abf57_25 5000000, check_a3371e1abf57_25 5000001) =
    (false, true, true, false) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第八条　申请地质勘查资格的单位，应当具备下列条件：
（一）具有法人资格；
（二）具有相应的专业技术人员、设备和资金；
（三）国家和省人民政府地质矿产主管部门规定的其他条件。
全部条件 · 「申请地质勘查资格的单位，应当具备下列条件：」
-/
def check_edd9a7f1d50c_8 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_edd9a7f1d50c_8 (x1 x2 x3 : Bool) :
    check_edd9a7f1d50c_8 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_edd9a7f1d50c_8, and_assoc]
example : (check_edd9a7f1d50c_8 true true true, check_edd9a7f1d50c_8 true true false, check_edd9a7f1d50c_8 false true true) =
    (true, false, false) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第十五条　对申请探矿权的，登记管理机关应当自收到申请之日起四十日内，按照申请在先的原则，作出准予登记或者不准予登记的决定，并书面通知探矿权申请人。不准予登记的，应当告之理由。
探矿权申请人在接到准予登记通知之日起三十日内，按照国家有关规定缴纳探矿权使用费，申请国家出资勘查并已经探明矿产地的，还应当缴纳探矿权价款，办理登记手续，领取勘查许可证，成为探矿权人。
日数余量 · 「自收到申请之日起四十日内」
-/
def check_edd9a7f1d50c_15 := remaining .day 40
theorem rule_edd9a7f1d50c_15 (used : Nat) :
    (∃ r : Int, check_edd9a7f1d50c_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_edd9a7f1d50c_15 .day 39, check_edd9a7f1d50c_15 .day 40, check_edd9a7f1d50c_15 .day 41, check_edd9a7f1d50c_15 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第十九条　登记管理机关应当自颁发勘查许可证之日起十日内，将登记发证项目的名称、探矿权人、区块范围和勘查许可证期限等事项，通知勘查项目所在地县级人民政府地质矿产主管部门，并对勘查区块登记发证情况，定期予以公告。
日数余量 · 「自颁发勘查许可证之日起十日内」
-/
def check_edd9a7f1d50c_19 := remaining .day 10
theorem rule_edd9a7f1d50c_19 (used : Nat) :
    (∃ r : Int, check_edd9a7f1d50c_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_edd9a7f1d50c_19 .day 9, check_edd9a7f1d50c_19 .day 10, check_edd9a7f1d50c_19 .day 11, check_edd9a7f1d50c_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第二十二条　探矿权人应当自领取勘查许可证之日起六个月内开始施工；自施工之日起五日内，分别向勘查项目所在地县级人民政府地质矿产主管部门和登记管理机关报告开工情况。
勘查项目所在地县级以上人民政府地质矿产主管部门检查勘查投入、勘查进展情况时，探矿权人应当如实报告并提供有关资料。对探矿权人要求保密的勘查工作成果资料、财务报表，有关人员应当予以保密。
日数余量 · 「自施工之日起五日内」
-/
def check_edd9a7f1d50c_22 := remaining .day 5
theorem rule_edd9a7f1d50c_22 (used : Nat) :
    (∃ r : Int, check_edd9a7f1d50c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_edd9a7f1d50c_22 .day 4, check_edd9a7f1d50c_22 .day 5, check_edd9a7f1d50c_22 .day 6, check_edd9a7f1d50c_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第二十四条　在勘查许可证有效期内，需要变更勘查区块范围、勘查对象、探矿权人名称、地址、勘查施工单位以及依法转让探矿权的，应当向原登记管理机关申请变更登记。
探矿权人在勘查许可证有效期内因故需要撤销勘查项目的，勘查许可证有效期届满不办理延续登记、不申请保留探矿权以及申请采矿权的，应当办理勘查许可证注销登记手续；未办理注销登记手续的，勘查许可证自行失效。
自勘查许可证注销或者自行失效之日起九十日内，原探矿权人不得申请已经注销或者自行失效的区块范围内的探矿权。
日数余量 · 「自勘查许可证注销或者自行失效之日起九十日内」
-/
def check_edd9a7f1d50c_24 := remaining .day 90
theorem rule_edd9a7f1d50c_24 (used : Nat) :
    (∃ r : Int, check_edd9a7f1d50c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_edd9a7f1d50c_24 .day 89, check_edd9a7f1d50c_24 .day 90, check_edd9a7f1d50c_24 .day 91, check_edd9a7f1d50c_24 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第三十五条　转让探矿权应当具备下列条件：
（一）自颁发勘查许可证之日起满二年，或者在勘查作业区内发现可供进一步勘查或者开采的矿产资源；
（二）完成规定的最低勘查投入；
（三）探矿权属没有争议；
（四）按照国家有关规定已经缴纳探矿权使用费、探矿权价款；
（五）国家和省人民政府地质矿产主管部门规定的其他条件。
全部条件 · 「转让探矿权应当具备下列条件：」
-/
def check_edd9a7f1d50c_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_edd9a7f1d50c_35 (x1 x2 x3 x4 x5 : Bool) :
    check_edd9a7f1d50c_35 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_edd9a7f1d50c_35, and_assoc]
example : (check_edd9a7f1d50c_35 true true true true true, check_edd9a7f1d50c_35 true true true true false, check_edd9a7f1d50c_35 false true true true true) =
    (true, false, false) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第三十八条　申请转让探矿权的，审批管理机关应当自收到转让申请之日起四十日内作出准予转让或者不准予转让的决定，并书面通知转让人和受让人。
准予转让的，转让人和受让人应当自收到批准转让通知之日起六十日内，到原登记管理机关办理变更登记手续。受让人按照国家有关规定缴纳有关费用后，领取勘查许可证，成为探矿权人。
批准转让的，转让合同自批准之日起生效。
不批准转让的，审批管理机关应当书面说明理由。
日数余量 · 「自收到转让申请之日起四十日内」
-/
def check_edd9a7f1d50c_38 := remaining .day 40
theorem rule_edd9a7f1d50c_38 (used : Nat) :
    (∃ r : Int, check_edd9a7f1d50c_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_edd9a7f1d50c_38 .day 39, check_edd9a7f1d50c_38 .day 40, check_edd9a7f1d50c_38 .day 41, check_edd9a7f1d50c_38 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第四十条　违反本条例规定，有下列行为之一的，由县级以上人民政府地质矿产主管部门按照分级管理权限分别情况，责令停止违法行为，予以警告，没收违法所得，并可处一千元以上三万元以下的罚款；情节严重的，原发证机关可以降低资格等级或者吊销资格证书，并可处三万元以上五万元以下的罚款：
（一）未按照地质勘查资格证书规定的业务范围从事地质勘查活动的；
（二）未取得地质勘查资格证书擅自进行地质勘查活动的；
（三）伪造、涂改或者转让、出租、出借地质勘查资格证书的；
（四）未按规定汇交地质勘查资料的。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_edd9a7f1d50c_40 := inBand 100000 3000000
theorem rule_edd9a7f1d50c_40 (fen : Nat) :
    check_edd9a7f1d50c_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_edd9a7f1d50c_40 99999, check_edd9a7f1d50c_40 100000, check_edd9a7f1d50c_40 3000000, check_edd9a7f1d50c_40 3000001) =
    (false, true, true, false) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文
第四十一条　违反本条例规定，有下列行为之一的，由县级以上人民政府地质矿产主管部门责令限期改正；逾期不改正的，处以二万元以下的罚款；情节严重的，处以二万元以上五万元以下的罚款；情节特别严重的，原发证机关可以吊销勘查许可证：
（一）不按照本条例规定备案、报告有关情况、拒绝接受监督检查或者弄虚作假的；
（二）未按照规定完成最低勘查投入的；
（三）已经领取勘查许可证的勘查项目，满六个月未开始施工，或者施工后无故停止勘查工作满六个月的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_edd9a7f1d50c_41 := inBand 2000000 5000000
theorem rule_edd9a7f1d50c_41 (fen : Nat) :
    check_edd9a7f1d50c_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_edd9a7f1d50c_41 1999999, check_edd9a7f1d50c_41 2000000, check_edd9a7f1d50c_41 5000000, check_edd9a7f1d50c_41 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
