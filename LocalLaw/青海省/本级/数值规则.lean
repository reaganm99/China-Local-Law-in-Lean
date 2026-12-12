import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文
第三十八条　违反本条例规定，损毁游览、服务等公用设施和其他设施的，由景区管理局责令停止违法行为、恢复原状或者采取补救措施，造成损失的，依法赔偿，并处五百元以上二千元以下的罚款；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff808081736bb19d017410c024d76436 := inBand 200000 1000000
theorem rule_ff808081736bb19d017410c024d76436 (fen : Nat) :
    fine_ff808081736bb19d017410c024d76436 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808081736bb19d017410c024d76436 199999, fine_ff808081736bb19d017410c024d76436 200000, fine_ff808081736bb19d017410c024d76436 1000000, fine_ff808081736bb19d017410c024d76436 1000001) =
    (false, true, true, false) := by decide

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文
第三十七条　在自然保护区内不服从管理机构管理的，由自然保护区管理机构责令改正，处以一百元以上五千元以下的罚款。
罚款区间 · 「一百元以上五千元以下的罚款」
-/
def fine_ff8081817e8f99c0017e999ff926494f := inBand 10000 500000
theorem rule_ff8081817e8f99c0017e999ff926494f (fen : Nat) :
    fine_ff8081817e8f99c0017e999ff926494f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_ff8081817e8f99c0017e999ff926494f 9999, fine_ff8081817e8f99c0017e999ff926494f 10000, fine_ff8081817e8f99c0017e999ff926494f 500000, fine_ff8081817e8f99c0017e999ff926494f 500001) =
    (false, true, true, false) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文
第七十五条　省人民代表大会及其常务委员会制定、修改、废止的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《青海省人民代表大会汇刊》《青海省人民代表大会常务委员会公报》、青海人大网和《青海日报》上刊载。青海日报社收到地方性法规的正式文本后，应当于十五日内在《青海日报》上刊载。
《青海省人民代表大会汇刊》和《青海省人民代表大会常务委员会公报》刊登的地方性法规文本为标准文本。
期限余量 · 「十五日内」
-/
def left_ff8081818d736ac1018d87d3e7c61656 := remaining .day 15
theorem rule_ff8081818d736ac1018d87d3e7c61656 (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018d87d3e7c61656 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d736ac1018d87d3e7c61656 .day 14, left_ff8081818d736ac1018d87d3e7c61656 .day 15, left_ff8081818d736ac1018d87d3e7c61656 .day 16, left_ff8081818d736ac1018d87d3e7c61656 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文
第三十八条　履行工资集体合同发生争议，双方经协商解决不成的，可以依法向合同履行地或者企业所在地劳动争议仲裁机构申请仲裁。对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
期限余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def left_4028abcc6127779301612800cc6a4233 := remaining .day 15
theorem rule_4028abcc6127779301612800cc6a4233 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612800cc6a4233 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612800cc6a4233 .day 14, left_4028abcc6127779301612800cc6a4233 .day 15, left_4028abcc6127779301612800cc6a4233 .day 16, left_4028abcc6127779301612800cc6a4233 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文
第三十九条　企业违反本条例规定，有下列情形之一的，由地方总工会提请同级人民政府或者有关部门责令限期改正；逾期不改的，由县级以上地方人民政府人力资源和社会保障行政部门对企业处以二千元以上二万元以下罚款，对企业法定代表人或者主要责任人处以一千元以上五千元以下罚款：
（一）拒绝建立职工代表大会制度的；
（二）拒绝建立厂务公开制度的；
（三）拒绝依法设立职工董事、职工监事的；
（四）拒绝召开或者不按规定召开职工代表大会的；
（五）拒绝提交应当由职工代表大会审议、决定的事项的；
（六）拒绝执行职工代表大会决议、决定的；
（七）拒绝公开应当公开的事项或者作虚假公开的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161280056e541a6 := inBand 100000 500000
theorem rule_4028abcc612777930161280056e541a6 (fen : Nat) :
    fine_4028abcc612777930161280056e541a6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161280056e541a6 99999, fine_4028abcc612777930161280056e541a6 100000, fine_4028abcc612777930161280056e541a6 500000, fine_4028abcc612777930161280056e541a6 500001) =
    (false, true, true, false) := by decide

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文
第十九条　支持金融机构为中小企业提供以应收账款、知识产权、存货、机器设备、仓单、特许经营收益权、股权等为担保品的担保融资。
中小企业以应收账款担保融资的，机关、事业单位和大型企业应当自中小企业提出确权请求之日起三十日内确认债权债务关系，支持中小企业融资。
期限余量 · 「自中小企业提出确权请求之日起三十日内」
-/
def left_ff808181857bc62f018584d60d0b0fe8 := remaining .day 30
theorem rule_ff808181857bc62f018584d60d0b0fe8 (used : Nat) :
    (∃ r : Int, left_ff808181857bc62f018584d60d0b0fe8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181857bc62f018584d60d0b0fe8 .day 29, left_ff808181857bc62f018584d60d0b0fe8 .day 30, left_ff808181857bc62f018584d60d0b0fe8 .day 31, left_ff808181857bc62f018584d60d0b0fe8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文
第四十条　科技成果完成单位可以规定或者与科技人员约定奖励和报酬的支付时限。
科技成果完成单位未规定或者未约定奖励和报酬支付时限的，以转让、许可等方式转化科技成果取得转化收入的，应当在取得收入之日起六十日内支付奖励和报酬；以作价入股方式转化科技成果取得股权的，应当在股权登记或者变更时完成股权奖励。法律法规另有规定的，从其规定。
期限余量 · 「六十日内」
-/
def left_ff8080817321d556017332d885490f46 := remaining .day 60
theorem rule_ff8080817321d556017332d885490f46 (used : Nat) :
    (∃ r : Int, left_ff8080817321d556017332d885490f46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8080817321d556017332d885490f46 .day 59, left_ff8080817321d556017332d885490f46 .day 60, left_ff8080817321d556017332d885490f46 .day 61, left_ff8080817321d556017332d885490f46 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文
第三十四条　失信信息在公共信用信息平台的开放期限内，信息主体依法纠正失信行为、消除不利影响的，可以向公共信用信息工作机构或者信息提供主体提出信用修复申请。
符合信用修复条件的，公共信用信息工作机构或者信息提供主体应当自受理申请之日起十个工作日内将其移出严重失信主体名单，终止公开相关失信信息，或者对相关失信信息进行标注、屏蔽或者删除。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff80808177e75f880178f397cf4f3ad7 := remaining .workday 10
theorem rule_ff80808177e75f880178f397cf4f3ad7 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178f397cf4f3ad7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808177e75f880178f397cf4f3ad7 .workday 9, left_ff80808177e75f880178f397cf4f3ad7 .workday 10, left_ff80808177e75f880178f397cf4f3ad7 .workday 11, left_ff80808177e75f880178f397cf4f3ad7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文
第三十五条　违反本条例规定，有下列行为之一的，由农业机械安全监督管理机构责令停止违法行为，限期办理有关证照，处以一百元以上五百元以下的罚款；拒不改正的，可以暂扣农业机械：
（一）未经考核或者考核不合格，从事农业机械驾驶、操作的；
（二）未办理农业机械注册登记或者过户手续，使用农业机械的；
（三）法律、法规规定的其他违法行为。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_4028abcc6127779301612863e6a922e3 := inBand 10000 50000
theorem rule_4028abcc6127779301612863e6a922e3 (fen : Nat) :
    fine_4028abcc6127779301612863e6a922e3 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc6127779301612863e6a922e3 9999, fine_4028abcc6127779301612863e6a922e3 10000, fine_4028abcc6127779301612863e6a922e3 50000, fine_4028abcc6127779301612863e6a922e3 50001) =
    (false, true, true, false) := by decide

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文
第十条　出版行政主管部门收到出版物批发或者零售业务申请后，对符合受理条件的予以受理，并自受理之日起二十个工作日内作出批准或者不予批准的决定。予以批准的，颁发《出版物经营许可证》；不予批准的，应当书面告知并说明理由。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_ff8080816eb1afb8016ebaeca33070dd := remaining .workday 20
theorem rule_ff8080816eb1afb8016ebaeca33070dd (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebaeca33070dd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8080816eb1afb8016ebaeca33070dd .workday 19, left_ff8080816eb1afb8016ebaeca33070dd .workday 20, left_ff8080816eb1afb8016ebaeca33070dd .workday 21, left_ff8080816eb1afb8016ebaeca33070dd .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文
第三十六条　违反本条例规定，从事动物饲养、屠宰加工的单位和个人接收未经指定通道进入本省的动物，由县级以上人民政府农业农村主管部门予以警告，可以处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818199e72c4f0199f0f6a3492078 := inBand 100000 500000
theorem rule_ff80818199e72c4f0199f0f6a3492078 (fen : Nat) :
    fine_ff80818199e72c4f0199f0f6a3492078 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818199e72c4f0199f0f6a3492078 99999, fine_ff80818199e72c4f0199f0f6a3492078 100000, fine_ff80818199e72c4f0199f0f6a3492078 500000, fine_ff80818199e72c4f0199f0f6a3492078 500001) =
    (false, true, true, false) := by decide

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文
第十九条　人力资源社会保障部门对违反劳动保障法律、法规和规章行为的调查，应当自立案之日起六十日内完成。有下列情形之一的，经人力资源社会保障部门负责人批准，可以延长三十日：
（一）用人单位欠薪，法定代表人或者负责人逃匿的；
（二）需要异地调查的；
（三）用人单位违法持续时间长，短期内难以查明的；
（四）其他情形复杂确需延长的。
期限余量 · 「自立案之日起六十日内」
-/
def left_ff808081736bb19d01741063653960fa := remaining .day 60
theorem rule_ff808081736bb19d01741063653960fa (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01741063653960fa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808081736bb19d01741063653960fa .day 59, left_ff808081736bb19d01741063653960fa .day 60, left_ff808081736bb19d01741063653960fa .day 61, left_ff808081736bb19d01741063653960fa .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文
第二十三条　违反本条例规定，犬只饲养单位或者个人拒不配合农业农村主管部门开展犬只驱虫工作的，由县级以上人民政府农业农村主管部门责令限期改正，可以处二百元以上一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818189b5beeb018a1b09001663f6 := inBand 100000 500000
theorem rule_ff80818189b5beeb018a1b09001663f6 (fen : Nat) :
    fine_ff80818189b5beeb018a1b09001663f6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818189b5beeb018a1b09001663f6 99999, fine_ff80818189b5beeb018a1b09001663f6 100000, fine_ff80818189b5beeb018a1b09001663f6 500000, fine_ff80818189b5beeb018a1b09001663f6 500001) =
    (false, true, true, false) := by decide

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文
第二十一条　承办单位对不属于本单位职责范围内的代表建议，应当自收到之日起10日内，向交办机关说明情况，经交办机关同意后及时退回。
交办机关对承办单位退回的代表建议，应当自收到之日起5日内另行交办。
期限余量 · 「自收到之日起10日内」
-/
def left_4028abcc612777930161285f99c61ec6 := remaining .day 10
theorem rule_4028abcc612777930161285f99c61ec6 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285f99c61ec6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161285f99c61ec6 .day 9, left_4028abcc612777930161285f99c61ec6 .day 10, left_4028abcc612777930161285f99c61ec6 .day 11, left_4028abcc612777930161285f99c61ec6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文
第二十六条　违反本条例规定，擅自移动或者破坏自然遗产地界桩、界碑和安全警示等标识标牌的，由可可西里自然遗产地管理机构责令停止违法行为、限期整改，并处以三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def fine_ff8081817e8f99c0017e99850fbb48ab := inBand 300000 500000
theorem rule_ff8081817e8f99c0017e99850fbb48ab (fen : Nat) :
    fine_ff8081817e8f99c0017e99850fbb48ab fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8081817e8f99c0017e99850fbb48ab 299999, fine_ff8081817e8f99c0017e99850fbb48ab 300000, fine_ff8081817e8f99c0017e99850fbb48ab 500000, fine_ff8081817e8f99c0017e99850fbb48ab 500001) =
    (false, true, true, false) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文
第三十九条　司法鉴定机构应当自受理司法鉴定委托之日起三十个工作日内完成委托事项，并出具司法鉴定文书。
司法鉴定事项涉及复杂、疑难、特殊的技术问题或者鉴定过程需要较长时间的，经司法鉴定机构负责人批准，完成司法鉴定的时间可以延长，但延长时间不得超过三十个工作日。
司法鉴定机构与委托人对完成司法鉴定时限另有约定的，从其约定。
因补充或者重新提取鉴定材料所需的时间，不计入司法鉴定时限。
期限余量 · 「自受理司法鉴定委托之日起三十个工作日内」
-/
def left_ff8081817e8f9846017e9a6721d972e2 := remaining .workday 30
theorem rule_ff8081817e8f9846017e9a6721d972e2 (used : Nat) :
    (∃ r : Int, left_ff8081817e8f9846017e9a6721d972e2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081817e8f9846017e9a6721d972e2 .workday 29, left_ff8081817e8f9846017e9a6721d972e2 .workday 30, left_ff8081817e8f9846017e9a6721d972e2 .workday 31, left_ff8081817e8f9846017e9a6721d972e2 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文
第十一条　有关国家机关和组织依照地方性法规、自治条例、单行条例（以下统称法规）的规定，对专门事项作出的配套规范性文件，应当自公布之日起三十日内报送法规制定机关备案；符合本条例第九条规定的，应当同时报送本级人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081819228951601926f62a5e45c66 := remaining .day 30
theorem rule_ff8081819228951601926f62a5e45c66 (used : Nat) :
    (∃ r : Int, left_ff8081819228951601926f62a5e45c66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819228951601926f62a5e45c66 .day 29, left_ff8081819228951601926f62a5e45c66 .day 30, left_ff8081819228951601926f62a5e45c66 .day 31, left_ff8081819228951601926f62a5e45c66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文
第二十七条　被征收人或者房屋征收部门对评估结果有异议的，应当自收到评估报告之日起十日内，向房地产价格评估机构提出书面复核评估申请。房地产价格评估机构应当自收到复核评估申请之日起十日内出具复核结果。
对复核结果有异议的，应当自收到复核结果之日起十日内向房地产价格评估专家委员会申请鉴定。房地产价格评估专家委员会应当自收到鉴定申请之日起十日内对评估报告出具书面鉴定意见。
期限余量 · 「自收到复核结果之日起十日内」
-/
def left_ff8081817a389099017a3d21a92705c3 := remaining .day 10
theorem rule_ff8081817a389099017a3d21a92705c3 (used : Nat) :
    (∃ r : Int, left_ff8081817a389099017a3d21a92705c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817a389099017a3d21a92705c3 .day 9, left_ff8081817a389099017a3d21a92705c3 .day 10, left_ff8081817a389099017a3d21a92705c3 .day 11, left_ff8081817a389099017a3d21a92705c3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文
第三十六条　设区的市、县级人民政府应当自征收土地公告发布之日起六十日内足额支付土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等的补偿费用。
被征地农村集体经济组织应当公布集体所有部分土地补偿费用的收支情况，接受监督。
期限余量 · 「自征收土地公告发布之日起六十日内」
-/
def left_ff8081819e48b44c019f071755b80401 := remaining .day 60
theorem rule_ff8081819e48b44c019f071755b80401 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019f071755b80401 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819e48b44c019f071755b80401 .day 59, left_ff8081819e48b44c019f071755b80401 .day 60, left_ff8081819e48b44c019f071755b80401 .day 61, left_ff8081819e48b44c019f071755b80401 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文
第三十五条　房产行政主管部门应当自受理登记申请之日起三十日内作出准予登记、暂缓登记、不予登记的决定。
对权属清楚，产权资料齐全的应当核准登记，并颁发房屋权属证书；对暂缓登记或不予登记的，应当作出书面决定，并送达房屋权利人。
期限余量 · 「自受理登记申请之日起三十日内」
-/
def left_ff808081736bb19d0174101a43ca5d06 := remaining .day 30
theorem rule_ff808081736bb19d0174101a43ca5d06 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174101a43ca5d06 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d0174101a43ca5d06 .day 29, left_ff808081736bb19d0174101a43ca5d06 .day 30, left_ff808081736bb19d0174101a43ca5d06 .day 31, left_ff808081736bb19d0174101a43ca5d06 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文
第五十五条　违反本条例规定，在禁止燃放烟花爆竹的区域和时段内燃放烟花爆竹的，由县级以上人民政府确定的监督管理部门责令停止燃放，处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808081736ba7420174106dfc305d20 := inBand 10000 50000
theorem rule_ff808081736ba7420174106dfc305d20 (fen : Nat) :
    fine_ff808081736ba7420174106dfc305d20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081736ba7420174106dfc305d20 9999, fine_ff808081736ba7420174106dfc305d20 10000, fine_ff808081736ba7420174106dfc305d20 50000, fine_ff808081736ba7420174106dfc305d20 50001) =
    (false, true, true, false) := by decide

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文
第六十一条　违反本条例规定，生产经营单位未按照要求进行专项安全风险研判和事故隐患排查的，由负有安全生产监督管理职责的部门责令限期改正，处二万元以上五万元以下的罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081818e750aac018ef454e16a2d51 := inBand 2000000 5000000
theorem rule_ff8081818e750aac018ef454e16a2d51 (fen : Nat) :
    fine_ff8081818e750aac018ef454e16a2d51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081818e750aac018ef454e16a2d51 1999999, fine_ff8081818e750aac018ef454e16a2d51 2000000, fine_ff8081818e750aac018ef454e16a2d51 5000000, fine_ff8081818e750aac018ef454e16a2d51 5000001) =
    (false, true, true, false) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文
第四十七条　申请举行大型宗教活动，应当由主办的宗教团体、寺观教堂在拟举行宗教活动的三十日前，向举办地的市（州）人民政府宗教事务部门提出书面申请，按规定提交相关材料。举办地的市（州）人民政府宗教事务部门应当自受理之日起十五日内，在征求本级人民政府公安机关、应急管理部门意见后，作出批准或者不予批准的决定。作出批准决定的，应当在批准之日起五日内报省人民政府宗教事务部门备案。
期限余量 · 「自受理之日起十五日内」
-/
def left_ff8081817b39d32a017b3d3644560203 := remaining .day 15
theorem rule_ff8081817b39d32a017b3d3644560203 (used : Nat) :
    (∃ r : Int, left_ff8081817b39d32a017b3d3644560203 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817b39d32a017b3d3644560203 .day 14, left_ff8081817b39d32a017b3d3644560203 .day 15, left_ff8081817b39d32a017b3d3644560203 .day 16, left_ff8081817b39d32a017b3d3644560203 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文
第十四条　被检查者对产品质量的检验结果有异议的，可以自收到检验结果之日起十五日内向实施监督抽查的部门或者其上级部门申请复检，由受理复检的部门作出复检结论。
复检费由申请人预付，责任方承担。
期限余量 · 「自收到检验结果之日起十五日内」
-/
def left_ff808081736bb19d0174104a82a65fbf := remaining .day 15
theorem rule_ff808081736bb19d0174104a82a65fbf (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174104a82a65fbf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736bb19d0174104a82a65fbf .day 14, left_ff808081736bb19d0174104a82a65fbf .day 15, left_ff808081736bb19d0174104a82a65fbf .day 16, left_ff808081736bb19d0174104a82a65fbf .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文
第二十五条　城市新建民用建筑，违反本办法规定不修建防空地下室的，由县级以上人民政府人民防空主管部门对当事人给予警告，并责令限期修建，可以按照下列规定并处罚款：
（一）建筑面积3000平方米以下的，处1万元以下罚款；
（二）建筑面积3000平方米至7000平方米的，处1万元以上5万元以下罚款；
（三）建筑面积7000平方米以上的，处5万元以上10万元以下罚款。
工程已竣工或者难以补建的，除对当事人给予警告、追缴易地建设费外，可以按前款规定并处罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff808181927f0e7b01943af66f9e3e19 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b01943af66f9e3e19 (fen : Nat) :
    fine_ff808181927f0e7b01943af66f9e3e19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01943af66f9e3e19 999999, fine_ff808181927f0e7b01943af66f9e3e19 1000000, fine_ff808181927f0e7b01943af66f9e3e19 5000000, fine_ff808181927f0e7b01943af66f9e3e19 5000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文
第十七条　代表总名额经确定后，不再变动。如果由于行政区划变动或者由于重大工程建设项目等原因造成人口较大变动的，该级人民代表大会的代表总名额依照选举法的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff80808177e75f880178f39edabc3b13 := remaining .day 30
theorem rule_ff80808177e75f880178f39edabc3b13 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178f39edabc3b13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808177e75f880178f39edabc3b13 .day 29, left_ff80808177e75f880178f39edabc3b13 .day 30, left_ff80808177e75f880178f39edabc3b13 .day 31, left_ff80808177e75f880178f39edabc3b13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文
第三十七条　核发建设工程规划许可证的城乡规划主管部门，应当自接到建设单位开工申请之日起十日内，组织定位、放线。未经定位、放线的，建设单位不得开工建设。基础工程或者隐蔽工程完工后，应当组织验线。
期限余量 · 「自接到建设单位开工申请之日起十日内」
-/
def left_ff808081736ba74201741072d78a5d73 := remaining .day 10
theorem rule_ff808081736ba74201741072d78a5d73 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201741072d78a5d73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081736ba74201741072d78a5d73 .day 9, left_ff808081736ba74201741072d78a5d73 .day 10, left_ff808081736ba74201741072d78a5d73 .day 11, left_ff808081736ba74201741072d78a5d73 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文
第二十五条　企业、事业单位、社会组织处分职工的，应当提前七日通知本单位工会，工会认为不适当的，有权提出意见。企业、事业单位、社会组织应当书面答复工会。
用人单位单方面解除职工劳动合同时，应当提前十五日将理由通知本单位工会。工会认为用人单位违反法律、法规和有关合同，要求重新研究处理的，用人单位应当研究工会的意见，并于收到工会意见之日起十五日内书面通知工会处理结果。
职工认为用人单位侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
期限余量 · 「十五日内」
-/
def left_ff8081819ff54a6401a047538ed6334e := remaining .day 15
theorem rule_ff8081819ff54a6401a047538ed6334e (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a047538ed6334e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54a6401a047538ed6334e .day 14, left_ff8081819ff54a6401a047538ed6334e .day 15, left_ff8081819ff54a6401a047538ed6334e .day 16, left_ff8081819ff54a6401a047538ed6334e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文
第十四条　归侨、侨眷因私事申请出境的，申请人应当提供有关证明，其所在单位应当及时提出意见；户口所在地的市、县公安机关在收到出境申请之日起三十日内应予审批，并将审批结果通知申请人。
归侨、侨眷因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境的，公安机关应当根据申请人提供的有效证明，及时办理审批手续。
期限余量 · 「三十日内」
-/
def left_ff808181927f127601943aee38bc51e8 := remaining .day 30
theorem rule_ff808181927f127601943aee38bc51e8 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601943aee38bc51e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f127601943aee38bc51e8 .day 29, left_ff808181927f127601943aee38bc51e8 .day 30, left_ff808181927f127601943aee38bc51e8 .day 31, left_ff808181927f127601943aee38bc51e8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文
第三十四条　公民、法人或者其他组织对招标投标活动中的违法违规行为，有权向有关行政部门举报、投诉。有关行政部门应当在受理投诉之日起十日内作出受理或者不受理的决定；受理案件的，应当在三十日内调查处理，并书面答复举报、投诉人。
期限余量 · 「三十日内」
-/
def left_ff80818185c967e20185cd2da4a12fb3 := remaining .day 30
theorem rule_ff80818185c967e20185cd2da4a12fb3 (used : Nat) :
    (∃ r : Int, left_ff80818185c967e20185cd2da4a12fb3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185c967e20185cd2da4a12fb3 .day 29, left_ff80818185c967e20185cd2da4a12fb3 .day 30, left_ff80818185c967e20185cd2da4a12fb3 .day 31, left_ff80818185c967e20185cd2da4a12fb3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文
第二十九条　在本省行政区域内进行考古发掘工作，应当在考古调查、勘探基础上，由省人民政府文物行政部门提出发掘计划，经国务院文物行政部门批准后，依照技术规范进行。
因建设工期紧迫或者有自然破坏等危险，确需对古文化遗址、古墓葬等文物进行抢救发掘的，应当由省人民政府文物行政部门组织发掘，并自开工之日起十个工作日内向国务院文物行政部门补办审批手续。
期限余量 · 「自开工之日起十个工作日内」
-/
def left_ff808081736bb19d01741078b50361b9 := remaining .workday 10
theorem rule_ff808081736bb19d01741078b50361b9 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01741078b50361b9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736bb19d01741078b50361b9 .workday 9, left_ff808081736bb19d01741078b50361b9 .workday 10, left_ff808081736bb19d01741078b50361b9 .workday 11, left_ff808081736bb19d01741078b50361b9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文
第二十一条　村民小组设组长一人，任期与村民委员会的任期相同，可以连选连任。
新一届村民委员会选举产生后，应当在三十日内组织召开村民小组会议推选村民小组组长。
村民委员会成员可以兼任村民小组组长。
期限余量 · 「三十日内」
-/
def left_ff808081736bb19d0174108d741062a7 := remaining .day 30
theorem rule_ff808081736bb19d0174108d741062a7 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174108d741062a7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d0174108d741062a7 .day 29, left_ff808081736bb19d0174108d741062a7 .day 30, left_ff808081736bb19d0174108d741062a7 .day 31, left_ff808081736bb19d0174108d741062a7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文
第三十二条　医疗保健机构或者人员未取得母婴保健技术许可，擅自从事婚前医学检查、遗传病诊断、产前诊断、终止妊娠手术和医学技术鉴定或者出具有关医学证明的，由县级人民政府卫生健康行政部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff808181927f127601943af2f509522c := inBand 500000 2000000
theorem rule_ff808181927f127601943af2f509522c (fen : Nat) :
    fine_ff808181927f127601943af2f509522c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f127601943af2f509522c 499999, fine_ff808181927f127601943af2f509522c 500000, fine_ff808181927f127601943af2f509522c 2000000, fine_ff808181927f127601943af2f509522c 2000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文
第三十四条　违反本办法规定，破坏或者擅自占用、填堵、拆除水土保持设施的，由县级以上人民政府水行政主管部门责令限期恢复原状；逾期不恢复原状的，处以五千元以上一万元以下的罚款；造成水土保持设施损坏的，依法赔偿损失。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff808081736ba74201741000aedc583b := inBand 500000 1000000
theorem rule_ff808081736ba74201741000aedc583b (fen : Nat) :
    fine_ff808081736ba74201741000aedc583b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808081736ba74201741000aedc583b 499999, fine_ff808081736ba74201741000aedc583b 500000, fine_ff808081736ba74201741000aedc583b 1000000, fine_ff808081736ba74201741000aedc583b 1000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文
第四十七条　违反本办法规定，采砂的单位和个人未按照防洪安全的需要及时清理尾堆、平整河道的，由县级以上人民政府水行政管理部门责令限期清理、平整；逾期不清理、平整的，经催告仍不履行，其后果已经或者将影响河势稳定、危害河岸堤防安全或者妨碍河道行洪的，由县级以上人民政府水行政管理部门强制清理、平整，所需费用由采砂的单位和个人承担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808081736bb19d01740ff7b2245b72 := inBand 1000000 10000000
theorem rule_ff808081736bb19d01740ff7b2245b72 (fen : Nat) :
    fine_ff808081736bb19d01740ff7b2245b72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081736bb19d01740ff7b2245b72 999999, fine_ff808081736bb19d01740ff7b2245b72 1000000, fine_ff808081736bb19d01740ff7b2245b72 10000000, fine_ff808081736bb19d01740ff7b2245b72 10000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文
第四十七条　违反本办法规定，有下列行为之一的，由测绘行政主管部门责令限期改正，给予警告；情节严重的，处以三千元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）擅自进行以测绘为目的的航空摄影与遥感的；
（二）擅自提供涉密测绘成果的；
（三）擅自复制、转让或者转借测绘成果的。
有前款第（二）、（三）项情形或者因提供未经检验及检验不合格的测绘成果造成损失的，依法承担赔偿责任。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161285e53361d88 := inBand 300000 3000000
theorem rule_4028abcc612777930161285e53361d88 (fen : Nat) :
    fine_4028abcc612777930161285e53361d88 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc612777930161285e53361d88 299999, fine_4028abcc612777930161285e53361d88 300000, fine_4028abcc612777930161285e53361d88 3000000, fine_4028abcc612777930161285e53361d88 3000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文
第三十八条　当事人对行政处罚决定不服的，可以在接到处罚决定通知书之日起三十日内，向上一级渔政监督管理机构申请复议或者向人民法院起诉；期满不起诉又不履行的，由作出处罚决定的机关申请人民法院强制执行。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016128574c18169c := remaining .day 30
theorem rule_4028abcc61277793016128574c18169c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128574c18169c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128574c18169c .day 29, left_4028abcc61277793016128574c18169c .day 30, left_4028abcc61277793016128574c18169c .day 31, left_4028abcc61277793016128574c18169c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文
第四十九条　重点用能单位未按规定报送能源利用状况报告或者报告内容不实的，由省节能主管部门或者省节能监察机构责令限期改正，逾期不改正的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081736ba74201741031b0475a86 := inBand 1000000 5000000
theorem rule_ff808081736ba74201741031b0475a86 (fen : Nat) :
    fine_ff808081736ba74201741031b0475a86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081736ba74201741031b0475a86 999999, fine_ff808081736ba74201741031b0475a86 1000000, fine_ff808081736ba74201741031b0475a86 5000000, fine_ff808081736ba74201741031b0475a86 5000001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文
第六十五条　行人、乘车人违反道路交通安全法律、法规和本办法关于道路通行规定的，处以警告或者五元以上十元以下罚款。
罚款区间 · 「五元以上十元以下罚款」
-/
def fine_ff8081817e8f99c0017e9a5fda465d21 := inBand 500 1000
theorem rule_ff8081817e8f99c0017e9a5fda465d21 (fen : Nat) :
    fine_ff8081817e8f99c0017e9a5fda465d21 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (fine_ff8081817e8f99c0017e9a5fda465d21 499, fine_ff8081817e8f99c0017e9a5fda465d21 500, fine_ff8081817e8f99c0017e9a5fda465d21 1000, fine_ff8081817e8f99c0017e9a5fda465d21 1001) =
    (false, true, true, false) := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文
第三十二条　当事人对行政处罚决定不服的，可在接到处罚通知之日起15日内，向作出处罚决定机关的上一级主管机关申请复议；对复议决定不服的，可以自接到复议决定之日起15日内，向人民法院起诉。当事人也可以在接到处罚通知之日起15日内，直接向人民法院起诉。当事人逾期不申请复议、不起诉又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
期限余量 · 「自接到复议决定之日起15日内」
-/
def left_4028abcc61277793016128653b43241f := remaining .day 15
theorem rule_4028abcc61277793016128653b43241f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128653b43241f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128653b43241f .day 14, left_4028abcc61277793016128653b43241f .day 15, left_4028abcc61277793016128653b43241f .day 16, left_4028abcc61277793016128653b43241f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文
第十条　申请举行集会、游行、示威要求解决具体问题的，主管公安机关可以通知有关机关或者单位同申请集会、游行、示威的负责人协商解决问题，并可将申请举行的时间推迟5日。有关机关或者单位应当在接到主管公安机关通知后3日内将协商结果书面报告主管公安机关。
期限余量 · 「3日内」
-/
def left_ff8081818d736ac1018d87ce92b6160b := remaining .day 3
theorem rule_ff8081818d736ac1018d87ce92b6160b (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018d87ce92b6160b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081818d736ac1018d87ce92b6160b .day 2, left_ff8081818d736ac1018d87ce92b6160b .day 3, left_ff8081818d736ac1018d87ce92b6160b .day 4, left_ff8081818d736ac1018d87ce92b6160b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文
第三十四条　建设行政管理部门和有关行政管理部门对从事建设工程活动的单位和个人提出的各类申请，应当自受理申请之日起二十日内办结或者作出书面答复。因特殊情况不能在二十日内办结或者答复的，经本行政管理部门负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。但是，法律、法规另有规定的，依照其规定。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc612777930161286c420a2aae := remaining .day 20
theorem rule_4028abcc612777930161286c420a2aae (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286c420a2aae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161286c420a2aae .day 19, left_4028abcc612777930161286c420a2aae .day 20, left_4028abcc612777930161286c420a2aae .day 21, left_4028abcc612777930161286c420a2aae .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文
第四十六条　违反本条例规定，矿山企业未达到经依法审查确定的开采回采率、采矿贫化率、选矿回收率、矿山水循环利用率和土地复垦率等指标的，由县级以上人民政府自然资源主管部门责令限期改正，处五万元以上五十万元以下的罚款；逾期不改正的，由采矿许可证颁发机关依法吊销采矿许可证。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817ddb134a017ddc31baa103b2 := inBand 5000000 50000000
theorem rule_ff8081817ddb134a017ddc31baa103b2 (fen : Nat) :
    fine_ff8081817ddb134a017ddc31baa103b2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817ddb134a017ddc31baa103b2 4999999, fine_ff8081817ddb134a017ddc31baa103b2 5000000, fine_ff8081817ddb134a017ddc31baa103b2 50000000, fine_ff8081817ddb134a017ddc31baa103b2 50000001) =
    (false, true, true, false) := by decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文
第十四条　工商、城建、规划、市容环卫、园林、公安等部门审批户外广告，应当分别自受理经营者或者发布者的申请之日起3个工作日内作出批准或不予批准的决定，逾期视为批准。
期限余量 · 「自受理经营者或者发布者的申请之日起3个工作日内」
-/
def left_4028abcc612777930161285edfe21e12 := remaining .workday 3
theorem rule_4028abcc612777930161285edfe21e12 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285edfe21e12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc612777930161285edfe21e12 .workday 2, left_4028abcc612777930161285edfe21e12 .workday 3, left_4028abcc612777930161285edfe21e12 .workday 4, left_4028abcc612777930161285edfe21e12 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文
第五十一条　县级以上人民政府应当建立完善旅游投诉统一受理机制，公布投诉受理机构和投诉电话，受理投诉事项。
对符合受理条件能够当场处理的投诉，应当当场处理；不能当场处理的，应当自收到投诉之日起六十日内作出处理决定；对应由其他部门处理的，应当及时转交有关部门，并告知投诉人。不符合受理条件的，应当将不予受理的理由告知投诉人。
期限余量 · 「自收到投诉之日起六十日内」
-/
def left_ff808081736bb19d0174104506475f86 := remaining .day 60
theorem rule_ff808081736bb19d0174104506475f86 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174104506475f86 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808081736bb19d0174104506475f86 .day 59, left_ff808081736bb19d0174104506475f86 .day 60, left_ff808081736bb19d0174104506475f86 .day 61, left_ff808081736bb19d0174104506475f86 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文
第四十二条　村民委员会成员要求辞职的，由本人向村民委员会提出书面报告。村民委员会自收到辞职报告之日起十日内作出决定，并在作出决定后五日内公告。
期限余量 · 「自收到辞职报告之日起十日内」
-/
def left_ff808081736bb19d017410d02a1264ca := remaining .day 10
theorem rule_ff808081736bb19d017410d02a1264ca (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017410d02a1264ca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081736bb19d017410d02a1264ca .day 9, left_ff808081736bb19d017410d02a1264ca .day 10, left_ff808081736bb19d017410d02a1264ca .day 11, left_ff808081736bb19d017410d02a1264ca .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文
第四十一条　机关、团体、企业事业单位违反本条例规定，有下列行为之一的，由县级人民政府责令改正，并可以处以5000元以上1万元以下的罚款：
（一）拒绝建立民兵、预备役组织的；
（二）拒绝执行民兵、预备役工作任务的；
（三）阻挠公民履行民兵、预备役义务的。
有前款行为的单位，其直接负责的主管人员和其他直接责任人员由主管部门给予行政处分，并可以由县级人民政府处以500元以下的罚款。
罚款区间 · 「5000元以上1万元以下的罚款」
-/
def fine_4028abcc61277793016127fad2a53bae := inBand 500000 1000000
theorem rule_4028abcc61277793016127fad2a53bae (fen : Nat) :
    fine_4028abcc61277793016127fad2a53bae fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127fad2a53bae 499999, fine_4028abcc61277793016127fad2a53bae 500000, fine_4028abcc61277793016127fad2a53bae 1000000, fine_4028abcc61277793016127fad2a53bae 1000001) =
    (false, true, true, false) := by decide

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文
第三十五条　民用航空管理部门和机场管理机构应当建立完善投诉受理制度，公布受理投诉的方式、处理流程、处理时限等，并自受理投诉之日起十个工作日内作出书面答复。
期限余量 · 「自受理投诉之日起十个工作日内」
-/
def left_2c90e5bb6a291f86016b92e75643280c := remaining .workday 10
theorem rule_2c90e5bb6a291f86016b92e75643280c (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016b92e75643280c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5bb6a291f86016b92e75643280c .workday 9, left_2c90e5bb6a291f86016b92e75643280c .workday 10, left_2c90e5bb6a291f86016b92e75643280c .workday 11, left_2c90e5bb6a291f86016b92e75643280c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文
第三十七条　违反本条例，有下列行为之一的，由气象主管机构责令改正，给予警告，有违法所得的，没收违法所得，可以并处一万元以上五万元以下的罚款：
（一）非法向社会传播或者发布气象灾情的；
（二）对气候资源开发利用项目，未经可行性论证或者论证后不符合开发条件进行开发利用的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818d170a71018d1b4cb6920eb5 := inBand 1000000 5000000
theorem rule_ff8081818d170a71018d1b4cb6920eb5 (fen : Nat) :
    fine_ff8081818d170a71018d1b4cb6920eb5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818d170a71018d1b4cb6920eb5 999999, fine_ff8081818d170a71018d1b4cb6920eb5 1000000, fine_ff8081818d170a71018d1b4cb6920eb5 5000000, fine_ff8081818d170a71018d1b4cb6920eb5 5000001) =
    (false, true, true, false) := by decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文
第四十六条　违反本条例规定，应当安装雷电防护装置而拒不安装的，由县级以上气象主管机构或者其他有关部门责令限期改正，逾期不改正的，处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081736ba742017410b0c5cd5fb2 := inBand 1000000 3000000
theorem rule_ff808081736ba742017410b0c5cd5fb2 (fen : Nat) :
    fine_ff808081736ba742017410b0c5cd5fb2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081736ba742017410b0c5cd5fb2 999999, fine_ff808081736ba742017410b0c5cd5fb2 1000000, fine_ff808081736ba742017410b0c5cd5fb2 3000000, fine_ff808081736ba742017410b0c5cd5fb2 3000001) =
    (false, true, true, false) := by decide

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文
第三十条　经不停车技术监控检测发现超限超载运输的，货物运输车辆驾驶人应当根据不停车检测技术监控设备的提示，到就近的公路超限检测站或者交通运输主管部门指定并公布的场所接受调查处理。
货物运输车辆驾驶人不主动接受调查处理的，县级以上人民政府交通运输主管部门应当以书面、电话、短信、公告等方式告知货物运输车辆驾驶人接受调查处理。
货物运输车辆驾驶人应当自接到告知之日起十五日内，到违法行为发生地县级以上人民政府交通运输主管部门接受调查处理。交通运输主管部门作出处理决定前，应当听取车辆驾驶人的陈述和申辩。无正当理由逾期不接受调查处理的，县级以上人民政府交通运输主管部门依法作出处理决定。
期限余量 · 「自接到告知之日起十五日内」
-/
def left_ff8081818d0c9751018d119ec3fb1458 := remaining .day 15
theorem rule_ff8081818d0c9751018d119ec3fb1458 (used : Nat) :
    (∃ r : Int, left_ff8081818d0c9751018d119ec3fb1458 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d0c9751018d119ec3fb1458 .day 14, left_ff8081818d0c9751018d119ec3fb1458 .day 15, left_ff8081818d0c9751018d119ec3fb1458 .day 16, left_ff8081818d0c9751018d119ec3fb1458 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文
第五十六条　消防救援机构和有关部门应当加强事中事后监管，发现火灾隐患及时通知有关单位和个人消除、整改，并对整改情况进行检查。有关单位和个人应当按照整改意见，在规定期限内整改。
消防救援机构和有关部门发现本地区存在重大火灾隐患的，应当提请本级人民政府督办。接到报告的人民政府应当及时核实情况，并自接到报告之日起三个工作日内组织或者责成有关部门、单位采取措施，限期整改。
期限余量 · 「自接到报告之日起三个工作日内」
-/
def left_ff8081817cbae2b2017cbb9fbfef07c1 := remaining .workday 3
theorem rule_ff8081817cbae2b2017cbb9fbfef07c1 (used : Nat) :
    (∃ r : Int, left_ff8081817cbae2b2017cbb9fbfef07c1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081817cbae2b2017cbb9fbfef07c1 .workday 2, left_ff8081817cbae2b2017cbb9fbfef07c1 .workday 3, left_ff8081817cbae2b2017cbb9fbfef07c1 .workday 4, left_ff8081817cbae2b2017cbb9fbfef07c1 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文
第十二条　国家安全机关应当自受理涉及国家安全事项的建设项目许可申请之日起二十个工作日内，根据下列情形作出决定：
（一）符合维护国家安全要求的，作出准予许可的书面决定；
（二）不符合维护国家安全要求，但通过采取国家安全防范措施可以消除安全隐患的，应当书面向申请人提出建设项目在设计、施工、使用等方面的安全防范要求，并在申请人将国家安全防范措施方案报国家安全机关审查同意后，作出准予许可的书面决定；
（三）不符合维护国家安全要求，且不能通过采取国家安全防范措施消除安全隐患的，作出不予许可的书面决定并说明理由。
国家安全机关在二十个工作日内不能作出决定的，经市（州）国家安全机关负责人批准，可以延长十个工作日，并应当告知申请人延长期限的理由。
期限余量 · 「自受理涉及国家安全事项的建设项目许可申请之日起二十个工作日内」
-/
def left_ff8081818b6b80c1018b6ec77061089e := remaining .workday 20
theorem rule_ff8081818b6b80c1018b6ec77061089e (used : Nat) :
    (∃ r : Int, left_ff8081818b6b80c1018b6ec77061089e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818b6b80c1018b6ec77061089e .workday 19, left_ff8081818b6b80c1018b6ec77061089e .workday 20, left_ff8081818b6b80c1018b6ec77061089e .workday 21, left_ff8081818b6b80c1018b6ec77061089e .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文
第五十二条　违反本条例第二十四条第二款规定，企业不公布或者未按规定要求公布重点水污染物排放情况的，由县级以上人民政府生态环境主管部门代为公布，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181905e6b3e01907141dccb2552 := inBand 1000000 10000000
theorem rule_ff808181905e6b3e01907141dccb2552 (fen : Nat) :
    fine_ff808181905e6b3e01907141dccb2552 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181905e6b3e01907141dccb2552 999999, fine_ff808181905e6b3e01907141dccb2552 1000000, fine_ff808181905e6b3e01907141dccb2552 10000000, fine_ff808181905e6b3e01907141dccb2552 10000001) =
    (false, true, true, false) := by decide

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文
第四十八条　违反本条例规定，擅自移动或者破坏重要湿地保护标志的，由县级以上人民政府林业草原主管部门责令停止违法行为，限期改正，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54ab801a0474b5def73e0 := inBand 50000 200000
theorem rule_ff8081819ff54ab801a0474b5def73e0 (fen : Nat) :
    fine_ff8081819ff54ab801a0474b5def73e0 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a0474b5def73e0 49999, fine_ff8081819ff54ab801a0474b5def73e0 50000, fine_ff8081819ff54ab801a0474b5def73e0 200000, fine_ff8081819ff54ab801a0474b5def73e0 200001) =
    (false, true, true, false) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第二十五条　筹备组应当自成立之日起六十日内组织召开首次业主大会会议。
首次业主大会会议表决通过管理规约、业主大会议事规则，并选举产生业主委员会。
期限余量 · 「自成立之日起六十日内」
-/
def left_ff8081819b697249019bd91ed316572e := remaining .day 60
theorem rule_ff8081819b697249019bd91ed316572e (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bd91ed316572e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819b697249019bd91ed316572e .day 59, left_ff8081819b697249019bd91ed316572e .day 60, left_ff8081819b697249019bd91ed316572e .day 61, left_ff8081819b697249019bd91ed316572e .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文
第六十一条　重点排污单位应当按照规定如实公开主要污染物的名称、排放方式、排放浓度和总量、环境自行监测方案和监测结果、超标排放情况，以及防治污染设施的建设和运行情况等生态环境信息，主动接受社会监督。
生态环境信息自生成或者变更之日起三十日内公开。
期限余量 · 「自生成或者变更之日起三十日内」
-/
def left_ff80818180e0a5d0018104c19d8a67b4 := remaining .day 30
theorem rule_ff80818180e0a5d0018104c19d8a67b4 (used : Nat) :
    (∃ r : Int, left_ff80818180e0a5d0018104c19d8a67b4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818180e0a5d0018104c19d8a67b4 .day 29, left_ff80818180e0a5d0018104c19d8a67b4 .day 30, left_ff80818180e0a5d0018104c19d8a67b4 .day 31, left_ff80818180e0a5d0018104c19d8a67b4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文
第三十七条　违反本条例规定，擅自迁移、损坏、改动警示标志和安全保护设施的，由省电信管理机构责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808081736ba7420174108071b75e78 := inBand 200000 2000000
theorem rule_ff808081736ba7420174108071b75e78 (fen : Nat) :
    fine_ff808081736ba7420174108071b75e78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808081736ba7420174108071b75e78 199999, fine_ff808081736ba7420174108071b75e78 200000, fine_ff808081736ba7420174108071b75e78 2000000, fine_ff808081736ba7420174108071b75e78 2000001) =
    (false, true, true, false) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文
第三十二条　电梯安装、改造、修理或者使用单位提出电梯检验检测申请的，电梯检验检测机构应当自受理之日起十个工作日内安排检验检测工作，并在检验检测完成后十个工作日内出具检验检测报告。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff808181927f127601943ace47eb512a := remaining .workday 10
theorem rule_ff808181927f127601943ace47eb512a (used : Nat) :
    (∃ r : Int, left_ff808181927f127601943ace47eb512a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f127601943ace47eb512a .workday 9, left_ff808181927f127601943ace47eb512a .workday 10, left_ff808181927f127601943ace47eb512a .workday 11, left_ff808181927f127601943ace47eb512a .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文
第十一条　设立畜禽定点屠宰厂（场）点的申请人，应当将书面申请、有关技术材料和说明文件提交市（州）人民政府农业农村主管部门。市（州）人民政府农业农村主管部门收到申请之日起五个工作日内，将申请材料报送本级人民政府。
市（州）人民政府应当自收到设立申请之日起二十日内，组织农业农村、生态环境、自然资源等主管部门，根据畜禽屠宰行业发展规划和本条例规定的条件进行审查，经征求省人民政府农业农村主管部门的意见确定，并颁发畜禽定点屠宰证书和畜禽定点屠宰标志牌。
畜禽定点屠宰厂（场）点变更生产地址的，应当依法重新申请畜禽定点屠宰证书。
市（州）人民政府应当将依法取得畜禽定点屠宰证书和定点屠宰标志牌的畜禽屠宰厂（场）点名单向社会公布，并报省人民政府备案。
期限余量 · 「自收到设立申请之日起二十日内」
-/
def left_ff808081752b7d430175545c42492277 := remaining .day 20
theorem rule_ff808081752b7d430175545c42492277 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430175545c42492277 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808081752b7d430175545c42492277 .day 19, left_ff808081752b7d430175545c42492277 .day 20, left_ff808081752b7d430175545c42492277 .day 21, left_ff808081752b7d430175545c42492277 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文
第三十七条　采矿权人在采矿许可证有效期内或者有效期届满，需要停办或者关闭矿山的，应当自决定停办或者关闭矿山之日起三十日内，到原审批发证机关申请办理采矿许可证注销登记手续。
期限余量 · 「自决定停办或者关闭矿山之日起三十日内」
-/
def left_ff8080816eb1afb8016ebb2317b47a04 := remaining .day 30
theorem rule_ff8080816eb1afb8016ebb2317b47a04 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb2317b47a04 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebb2317b47a04 .day 29, left_ff8080816eb1afb8016ebb2317b47a04 .day 30, left_ff8080816eb1afb8016ebb2317b47a04 .day 31, left_ff8080816eb1afb8016ebb2317b47a04 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文
第四十条　社区戒毒人员应当自收到责令社区戒毒决定书之日起十五日内到社区戒毒执行地乡（镇）人民政府、街道办事处报到。无正当理由逾期不报到的，视为拒绝接受社区戒毒。
乡（镇）人民政府、街道办事处应当与社区戒毒人员签订社区戒毒协议。对违反社区戒毒协议的戒毒人员，参与社区戒毒的工作人员应当对其进行批评、教育；对拒绝接受社区戒毒，在社区戒毒期间又吸食、注射毒品，以及严重违反社区戒毒协议的，应当及时向社区戒毒执行地公安机关报告。
期限余量 · 「自收到责令社区戒毒决定书之日起十五日内」
-/
def left_ff8081817a389105017a3d1ba0640719 := remaining .day 15
theorem rule_ff8081817a389105017a3d1ba0640719 (used : Nat) :
    (∃ r : Int, left_ff8081817a389105017a3d1ba0640719 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817a389105017a3d1ba0640719 .day 14, left_ff8081817a389105017a3d1ba0640719 .day 15, left_ff8081817a389105017a3d1ba0640719 .day 16, left_ff8081817a389105017a3d1ba0640719 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文
第二十条　县级以上人民政府统计机构在调查统计违法行为或者核查统计数据时，有权发出统计检查查询书。检查对象应当自接到统计检查查询书之日起十个工作日内作出书面答复，并提供相关证明和资料。
期限余量 · 「自接到统计检查查询书之日起十个工作日内」
-/
def left_ff808181989c88400198a2a62d1a4cdf := remaining .workday 10
theorem rule_ff808181989c88400198a2a62d1a4cdf (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a2a62d1a4cdf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181989c88400198a2a62d1a4cdf .workday 9, left_ff808181989c88400198a2a62d1a4cdf .workday 10, left_ff808181989c88400198a2a62d1a4cdf .workday 11, left_ff808181989c88400198a2a62d1a4cdf .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文
第四十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业草原行政主管部门给予行政处罚：
（一）无故不履行植树义务的，责令限期履行义务，超过期限仍不履行的，处以每人六十元以上一百元以下的罚款；
（二）在幼林地、新造林地、封山育林区砍柴、毁苗、放牧造成林木毁坏的，责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木；
（三）虚报造林面积、退耕还林还草面积，骗取造林经费和国家补助粮款的，除追缴所得金额和补助粮外，并处以骗取经费和补助粮的一至三倍罚款。
罚款区间 · 「六十元以上一百元以下的罚款」
-/
def fine_ff808081736ba7420174102745f95a16 := inBand 6000 10000
theorem rule_ff808081736ba7420174102745f95a16 (fen : Nat) :
    fine_ff808081736ba7420174102745f95a16 fen = true ↔ 6000 ≤ fen ∧ fen - 6000 ≤ 4000 :=
  offset_iff 6000 10000 fen (by decide)
example : (fine_ff808081736ba7420174102745f95a16 5999, fine_ff808081736ba7420174102745f95a16 6000, fine_ff808081736ba7420174102745f95a16 10000, fine_ff808081736ba7420174102745f95a16 10001) =
    (false, true, true, false) := by decide

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文
第十七条　对行政执法机关应当履行而未履行行政执法职责的，行政执法监督机构可以制发行政执法监督督办函，督促其依法履行职责。
对行政执法监督工作中查明的违法或者明显不当的行政执法问题，行政执法监督机构可以制发行政执法监督意见书，监督有关行政执法机关予以纠正。
行政执法机关应当自收到行政执法监督督办函或者意见书之日起三十日内履行或者纠正，并将纠正情况书面报告行政执法监督机构。情况复杂需延期的，经行政执法监督机构同意，可以适当延长，但延长期限不得超过三十日。
期限余量 · 「自收到行政执法监督督办函或者意见书之日起三十日内」
-/
def left_ff8081819dba1254019dbe37ad830f0a := remaining .day 30
theorem rule_ff8081819dba1254019dbe37ad830f0a (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dbe37ad830f0a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819dba1254019dbe37ad830f0a .day 29, left_ff8081819dba1254019dbe37ad830f0a .day 30, left_ff8081819dba1254019dbe37ad830f0a .day 31, left_ff8081819dba1254019dbe37ad830f0a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文
第二十一条　新建小区、新设单位，由产权人或者管理者到所在地邮政企业办理用户通邮手续。
邮政企业应当自受理用户办理通邮之日起十日内安排投递。暂不具备通邮条件的，邮政企业应当与用户协商并签订协议，将邮件投递至协议确定的已通邮的邮件代收点或者智能快件（信包）箱。
用户变更名称、邮件投递地址的，应当在变更前十日内书面通知邮政企业。
期限余量 · 「自受理用户办理通邮之日起十日内」
-/
def left_ff808181857bc62f01859b05b0173da1 := remaining .day 10
theorem rule_ff808181857bc62f01859b05b0173da1 (used : Nat) :
    (∃ r : Int, left_ff808181857bc62f01859b05b0173da1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181857bc62f01859b05b0173da1 .day 9, left_ff808181857bc62f01859b05b0173da1 .day 10, left_ff808181857bc62f01859b05b0173da1 .day 11, left_ff808181857bc62f01859b05b0173da1 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文
第二十二条　违反本条例规定，人工繁育野生动物未建立物种系谱、繁育档案和个体数据的，由县级以上人民政府野生动物保护主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819aedd759019b266cb995298c := inBand 100000 1000000
theorem rule_ff8081819aedd759019b266cb995298c (fen : Nat) :
    fine_ff8081819aedd759019b266cb995298c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819aedd759019b266cb995298c 99999, fine_ff8081819aedd759019b266cb995298c 100000, fine_ff8081819aedd759019b266cb995298c 1000000, fine_ff8081819aedd759019b266cb995298c 1000001) =
    (false, true, true, false) := by decide

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文
第四十八条　违反本条例规定，爆破单位在实施爆破作业前未及时履行告知义务的，由作业实施地县级人民政府地震工作主管部门给予警告，并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff808081736bb19d017410ae72026385 := inBand 200000 1000000
theorem rule_ff808081736bb19d017410ae72026385 (fen : Nat) :
    fine_ff808081736bb19d017410ae72026385 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808081736bb19d017410ae72026385 199999, fine_ff808081736bb19d017410ae72026385 200000, fine_ff808081736bb19d017410ae72026385 1000000, fine_ff808081736bb19d017410ae72026385 1000001) =
    (false, true, true, false) := by decide

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文
第十三条　鼓励支持公民、法人和其他组织向县级以上人民政府文化和旅游主管部门提供非物质文化遗产线索和资料。
公民、法人和其他组织依法进行非物质文化遗产调查的，应当自调查结束之日起六十日内，将调查所取得的实物图片、资料复制件提交县级以上人民政府文化和旅游主管部门。
期限余量 · 「自调查结束之日起六十日内」
-/
def left_ff8081817cbae2b2017cbb9c8e5207aa := remaining .day 60
theorem rule_ff8081817cbae2b2017cbb9c8e5207aa (used : Nat) :
    (∃ r : Int, left_ff8081817cbae2b2017cbb9c8e5207aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817cbae2b2017cbb9c8e5207aa .day 59, left_ff8081817cbae2b2017cbb9c8e5207aa .day 60, left_ff8081817cbae2b2017cbb9c8e5207aa .day 61, left_ff8081817cbae2b2017cbb9c8e5207aa .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文
第十五条　有下列情形之一的，应当办理退付：
（一）擅自提高标准、扩大范围多征的；
（二）发生技术性差错需要退付的；
（三）经财政部门核准的其他退付款项。
缴款人要求退付的，由缴款人向执收单位或者受委托单位提出书面申请，执收单位或者受委托单位应当在十个工作日内核实，报经本级人民政府财政部门审批后退付缴款人。
执收单位或者受委托单位发现需要向缴款人退付的，应当在五个工作日内书面报本级人民政府财政部门审批，经批准后主动退付给缴款人。
财政部门接到退付申请后，属于本级管理权限的，应当在二十个工作日内审批并退付给执收单位或者受委托单位；涉及上级财政部门管理的非税收入的，应当在十五个工作日内审核后，按规定程序上报上级财政部门审批。
期限余量 · 「二十个工作日内」
-/
def left_ff80818185c9665f0185cd36fcc119d4 := remaining .workday 20
theorem rule_ff80818185c9665f0185cd36fcc119d4 (used : Nat) :
    (∃ r : Int, left_ff80818185c9665f0185cd36fcc119d4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818185c9665f0185cd36fcc119d4 .workday 19, left_ff80818185c9665f0185cd36fcc119d4 .workday 20, left_ff80818185c9665f0185cd36fcc119d4 .workday 21, left_ff80818185c9665f0185cd36fcc119d4 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文
第五十六条　县级以上人民政府出台事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财税政策前，应当征求本级人民代表大会常务委员会的意见；重大财税政策出台后，应当在十五个工作日内报送本级人民代表大会常务委员会备案。本级人民代表大会财政经济委员会、常务委员会预算工作委员会负责备案的审查工作。
期限余量 · 「十五个工作日内」
-/
def left_ff8081817ddb134a017ddc1ce114030c := remaining .workday 15
theorem rule_ff8081817ddb134a017ddc1ce114030c (used : Nat) :
    (∃ r : Int, left_ff8081817ddb134a017ddc1ce114030c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817ddb134a017ddc1ce114030c .workday 14, left_ff8081817ddb134a017ddc1ce114030c .workday 15, left_ff8081817ddb134a017ddc1ce114030c .workday 16, left_ff8081817ddb134a017ddc1ce114030c .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文
第十二条　县级人民政府食品安全监管部门受理申请后，应当审查申请材料，进行现场核查，并根据审查、核查结果，自受理之日起十五个工作日内作出是否准予许可的决定。准予许可的，颁发食品小作坊许可证，并向社会公布；不予许可的，应当书面告知申请人并说明理由。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_ff808081736bb19d017410a2027c633c := remaining .workday 15
theorem rule_ff808081736bb19d017410a2027c633c (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017410a2027c633c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808081736bb19d017410a2027c633c .workday 14, left_ff808081736bb19d017410a2027c633c .workday 15, left_ff808081736bb19d017410a2027c633c .workday 16, left_ff808081736bb19d017410a2027c633c .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文
第三十九条　违反本条例规定，擅自改变、破坏饮用水水源保护区地理界标、警示标志和防护设施的，由县级以上人民政府水行政主管部门责令其停止违法行为，恢复原状；情节严重的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808081736ba7420174107d26975e40 := inBand 100000 500000
theorem rule_ff808081736ba7420174107d26975e40 (fen : Nat) :
    fine_ff808081736ba7420174107d26975e40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081736ba7420174107d26975e40 99999, fine_ff808081736ba7420174107d26975e40 100000, fine_ff808081736ba7420174107d26975e40 500000, fine_ff808081736ba7420174107d26975e40 500001) =
    (false, true, true, false) := by decide

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文
第四十八条　违反本条例规定，高速公路经营者擅自关闭收费站、服务区的，由省人民政府交通运输主管部门责令改正，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816f21a161016f319044e61557 := inBand 1000000 3000000
theorem rule_ff8080816f21a161016f319044e61557 (fen : Nat) :
    fine_ff8080816f21a161016f319044e61557 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816f21a161016f319044e61557 999999, fine_ff8080816f21a161016f319044e61557 1000000, fine_ff8080816f21a161016f319044e61557 3000000, fine_ff8080816f21a161016f319044e61557 3000001) =
    (false, true, true, false) := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文
第三十三条　违反本条例规定，投喂旱獭等鼠疫疫源动物的，由县级以上人民政府卫生健康主管部门责令停止违法行为，给予警告；情节严重的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80808177e75f880178f3af1d8f3b55 := inBand 20000 100000
theorem rule_ff80808177e75f880178f3af1d8f3b55 (fen : Nat) :
    fine_ff80808177e75f880178f3af1d8f3b55 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80808177e75f880178f3af1d8f3b55 19999, fine_ff80808177e75f880178f3af1d8f3b55 20000, fine_ff80808177e75f880178f3af1d8f3b55 100000, fine_ff80808177e75f880178f3af1d8f3b55 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
