import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当在门户网站、政务服务平台等醒目位置设置惠企政策专区，及时汇集本地区、本领域涉及中小企业的优惠政策，完善惠企政策移动端服务，提供在线申请、在线反馈、应享未享提醒等服务，确保财政补贴、税费减免、稳岗扩岗等惠企政策落实到位。
义务限定核对·时间地点或场合
-/
def check_1d5c2d7c2c8b_42 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", .occasion, "在门户网站、政务服务平台等醒目位置设置惠企政策专区，及时汇集本地区、本领域涉及中小企业的优惠政策，完善惠企政策移动端服务，提供在线申请、在线反馈、应享未享提醒等服务，确保财政补贴、税费减免、稳岗扩岗等惠企政策落实到位"⟩
theorem rule_1d5c2d7c2c8b_42 (e : Evidence) :
    (review check_1d5c2d7c2c8b_42 e = .matched ↔
      e.scope check_1d5c2d7c2c8b_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_1d5c2d7c2c8b_42.conduct = .yes ∧ e.qualification check_1d5c2d7c2c8b_42.aspect check_1d5c2d7c2c8b_42.conduct = .yes) ∧
    (review check_1d5c2d7c2c8b_42 e = .wrongQualification ↔
      e.scope check_1d5c2d7c2c8b_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_1d5c2d7c2c8b_42.conduct = .yes ∧ e.qualification check_1d5c2d7c2c8b_42.aspect check_1d5c2d7c2c8b_42.conduct = .no) :=
  outcomes check_1d5c2d7c2c8b_42 e
example : tests check_1d5c2d7c2c8b_42 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十五条（节选）　合同期满前六十日内，双方应当依照本条例规定的程序重新协商订立或者续订工资集体合同。
义务限定核对·依据或标准
-/
def check_666f3d3ea3ae_35 : Rule :=
  ⟨"合同期满前六十日内，双方应当", .basis, "依照本条例规定的程序重新协商订立或者续订工资集体合同"⟩
theorem rule_666f3d3ea3ae_35 (e : Evidence) :
    (review check_666f3d3ea3ae_35 e = .matched ↔
      e.scope check_666f3d3ea3ae_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_666f3d3ea3ae_35.conduct = .yes ∧ e.qualification check_666f3d3ea3ae_35.aspect check_666f3d3ea3ae_35.conduct = .yes) ∧
    (review check_666f3d3ea3ae_35 e = .wrongQualification ↔
      e.scope check_666f3d3ea3ae_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_666f3d3ea3ae_35.conduct = .yes ∧ e.qualification check_666f3d3ea3ae_35.aspect check_666f3d3ea3ae_35.conduct = .no) :=
  outcomes check_666f3d3ea3ae_35 e
example : tests check_666f3d3ea3ae_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十四条（节选）　直接选举的，选举委员会应当在选举日前向选民介绍代表候选人的情况。
义务限定核对·时间地点或场合
-/
def check_d618a471594d_34 : Rule :=
  ⟨"直接选举的，选举委员会应当", .occasion, "在选举日前向选民介绍代表候选人的情况"⟩
theorem rule_d618a471594d_34 (e : Evidence) :
    (review check_d618a471594d_34 e = .matched ↔
      e.scope check_d618a471594d_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_d618a471594d_34.conduct = .yes ∧ e.qualification check_d618a471594d_34.aspect check_d618a471594d_34.conduct = .yes) ∧
    (review check_d618a471594d_34 e = .wrongQualification ↔
      e.scope check_d618a471594d_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_d618a471594d_34.conduct = .yes ∧ e.qualification check_d618a471594d_34.aspect check_d618a471594d_34.conduct = .no) :=
  outcomes check_d618a471594d_34 e
example : tests check_d618a471594d_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十六条（节选）　获得过半数选票的当选代表的人数少于应选代表的名额时，不足的名额应当在没有当选的代表候选人中另行选举。
义务限定核对·时间地点或场合
-/
def check_d618a471594d_46 : Rule :=
  ⟨"获得过半数选票的当选代表的人数少于应选代表的名额时，不足的名额应当", .occasion, "在没有当选的代表候选人中另行选举"⟩
theorem rule_d618a471594d_46 (e : Evidence) :
    (review check_d618a471594d_46 e = .matched ↔
      e.scope check_d618a471594d_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_d618a471594d_46.conduct = .yes ∧ e.qualification check_d618a471594d_46.aspect check_d618a471594d_46.conduct = .yes) ∧
    (review check_d618a471594d_46 e = .wrongQualification ↔
      e.scope check_d618a471594d_46.context = .yes ∧ e.linked = .yes ∧
      e.action check_d618a471594d_46.conduct = .yes ∧ e.qualification check_d618a471594d_46.aspect check_d618a471594d_46.conduct = .no) :=
  outcomes check_d618a471594d_46 e
example : tests check_d618a471594d_46 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十八条（节选）　商品房预售人应当在商品房预售合同签订之日起三十日内，将商品房预售合同报县级以上人民政府开发主管部门登记备案。
义务限定核对·时间地点或场合
-/
def check_9dd09d1d19e5_28 : Rule :=
  ⟨"商品房预售人应当", .occasion, "在商品房预售合同签订之日起三十日内，将商品房预售合同报县级以上人民政府开发主管部门登记备案"⟩
theorem rule_9dd09d1d19e5_28 (e : Evidence) :
    (review check_9dd09d1d19e5_28 e = .matched ↔
      e.scope check_9dd09d1d19e5_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_9dd09d1d19e5_28.conduct = .yes ∧ e.qualification check_9dd09d1d19e5_28.aspect check_9dd09d1d19e5_28.conduct = .yes) ∧
    (review check_9dd09d1d19e5_28 e = .wrongQualification ↔
      e.scope check_9dd09d1d19e5_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_9dd09d1d19e5_28.conduct = .yes ∧ e.qualification check_9dd09d1d19e5_28.aspect check_9dd09d1d19e5_28.conduct = .no) :=
  outcomes check_9dd09d1d19e5_28 e
example : tests check_9dd09d1d19e5_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第二十七条（节选）　基础数据库应当在自治区公共数据资源平台集中建设或者通过与自治区公共数据资源平台对接，实现无条件归集。
义务限定核对·时间地点或场合
-/
def check_78b8edc354ce_27 : Rule :=
  ⟨"基础数据库应当", .occasion, "在自治区公共数据资源平台集中建设或者通过与自治区公共数据资源平台对接，实现无条件归集"⟩
theorem rule_78b8edc354ce_27 (e : Evidence) :
    (review check_78b8edc354ce_27 e = .matched ↔
      e.scope check_78b8edc354ce_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_78b8edc354ce_27.conduct = .yes ∧ e.qualification check_78b8edc354ce_27.aspect check_78b8edc354ce_27.conduct = .yes) ∧
    (review check_78b8edc354ce_27 e = .wrongQualification ↔
      e.scope check_78b8edc354ce_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_78b8edc354ce_27.conduct = .yes ∧ e.qualification check_78b8edc354ce_27.aspect check_78b8edc354ce_27.conduct = .no) :=
  outcomes check_78b8edc354ce_27 e
example : tests check_78b8edc354ce_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第八条（节选）　爱国主义教育基地、图书馆、青少年宫、儿童活动中心、科技馆等场所应当对未成年人免费开放。
义务限定核对·所涉对象
-/
def check_8874921c0d76_8 : Rule :=
  ⟨"爱国主义教育基地、图书馆、青少年宫、儿童活动中心、科技馆等场所应当", .target, "对未成年人免费开放"⟩
theorem rule_8874921c0d76_8 (e : Evidence) :
    (review check_8874921c0d76_8 e = .matched ↔
      e.scope check_8874921c0d76_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_8874921c0d76_8.conduct = .yes ∧ e.qualification check_8874921c0d76_8.aspect check_8874921c0d76_8.conduct = .yes) ∧
    (review check_8874921c0d76_8 e = .wrongQualification ↔
      e.scope check_8874921c0d76_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_8874921c0d76_8.conduct = .yes ∧ e.qualification check_8874921c0d76_8.aspect check_8874921c0d76_8.conduct = .no) :=
  outcomes check_8874921c0d76_8 e
example : tests check_8874921c0d76_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第二十条（节选）　水库报废应当依照国家关于水库降等与报废管理办法的有关规定，经过论证、审批等程序后实施。
义务限定核对·依据或标准
-/
def check_1082d7ebd9a5_20 : Rule :=
  ⟨"水库报废应当", .basis, "依照国家关于水库降等与报废管理办法的有关规定，经过论证、审批等程序后实施"⟩
theorem rule_1082d7ebd9a5_20 (e : Evidence) :
    (review check_1082d7ebd9a5_20 e = .matched ↔
      e.scope check_1082d7ebd9a5_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_1082d7ebd9a5_20.conduct = .yes ∧ e.qualification check_1082d7ebd9a5_20.aspect check_1082d7ebd9a5_20.conduct = .yes) ∧
    (review check_1082d7ebd9a5_20 e = .wrongQualification ↔
      e.scope check_1082d7ebd9a5_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_1082d7ebd9a5_20.conduct = .yes ∧ e.qualification check_1082d7ebd9a5_20.aspect check_1082d7ebd9a5_20.conduct = .no) :=
  outcomes check_1082d7ebd9a5_20 e
example : tests check_1082d7ebd9a5_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第八条（节选）　县级以上人民政府每年应当在本级财政预算中安排一定比例的节能专项资金，支持节能技术研究开发、节能技术和产品的示范与推广、重点节能工程的实施、节能宣传培训、信息服务和表彰奖励等。
义务限定核对·时间地点或场合
-/
def check_42a2ead5104d_8 : Rule :=
  ⟨"县级以上人民政府每年应当", .occasion, "在本级财政预算中安排一定比例的节能专项资金，支持节能技术研究开发、节能技术和产品的示范与推广、重点节能工程的实施、节能宣传培训、信息服务和表彰奖励等"⟩
theorem rule_42a2ead5104d_8 (e : Evidence) :
    (review check_42a2ead5104d_8 e = .matched ↔
      e.scope check_42a2ead5104d_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a2ead5104d_8.conduct = .yes ∧ e.qualification check_42a2ead5104d_8.aspect check_42a2ead5104d_8.conduct = .yes) ∧
    (review check_42a2ead5104d_8 e = .wrongQualification ↔
      e.scope check_42a2ead5104d_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a2ead5104d_8.conduct = .yes ∧ e.qualification check_42a2ead5104d_8.aspect check_42a2ead5104d_8.conduct = .no) :=
  outcomes check_42a2ead5104d_8 e
example : tests check_42a2ead5104d_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十四条（节选）　广播电视传输运营服务提供者应当在用户收视服务期限届满前通过手机短信、电视字幕等方式将收视服务期限届满信息告知用户。
义务限定核对·时间地点或场合
-/
def check_8980488282e3_24 : Rule :=
  ⟨"广播电视传输运营服务提供者应当", .occasion, "在用户收视服务期限届满前通过手机短信、电视字幕等方式将收视服务期限届满信息告知用户"⟩
theorem rule_8980488282e3_24 (e : Evidence) :
    (review check_8980488282e3_24 e = .matched ↔
      e.scope check_8980488282e3_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_8980488282e3_24.conduct = .yes ∧ e.qualification check_8980488282e3_24.aspect check_8980488282e3_24.conduct = .yes) ∧
    (review check_8980488282e3_24 e = .wrongQualification ↔
      e.scope check_8980488282e3_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_8980488282e3_24.conduct = .yes ∧ e.qualification check_8980488282e3_24.aspect check_8980488282e3_24.conduct = .no) :=
  outcomes check_8980488282e3_24 e
example : tests check_8980488282e3_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十四条（节选）　水路运输经营者应当配合监督检查，如实提供有关凭证、文件以及其他相关资料。
义务限定核对·共同参与
-/
def check_df6a4cf76645_24 : Rule :=
  ⟨"水路运输经营者应当", .joint, "配合监督检查，如实提供有关凭证、文件以及其他相关资料"⟩
theorem rule_df6a4cf76645_24 (e : Evidence) :
    (review check_df6a4cf76645_24 e = .matched ↔
      e.scope check_df6a4cf76645_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_df6a4cf76645_24.conduct = .yes ∧ e.qualification check_df6a4cf76645_24.aspect check_df6a4cf76645_24.conduct = .yes) ∧
    (review check_df6a4cf76645_24 e = .wrongQualification ↔
      e.scope check_df6a4cf76645_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_df6a4cf76645_24.conduct = .yes ∧ e.qualification check_df6a4cf76645_24.aspect check_df6a4cf76645_24.conduct = .no) :=
  outcomes check_df6a4cf76645_24 e
example : tests check_df6a4cf76645_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十五条（节选）　审批机关应当向社会公布其审批的职业学校、职业培训机构的名称、地址、举办者、办学层次、性质、规模及批准文号等。
义务限定核对·接收方
-/
def check_389391b7d573_15 : Rule :=
  ⟨"审批机关应当", .recipient, "向社会公布其审批的职业学校、职业培训机构的名称、地址、举办者、办学层次、性质、规模及批准文号等"⟩
theorem rule_389391b7d573_15 (e : Evidence) :
    (review check_389391b7d573_15 e = .matched ↔
      e.scope check_389391b7d573_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_389391b7d573_15.conduct = .yes ∧ e.qualification check_389391b7d573_15.aspect check_389391b7d573_15.conduct = .yes) ∧
    (review check_389391b7d573_15 e = .wrongQualification ↔
      e.scope check_389391b7d573_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_389391b7d573_15.conduct = .yes ∧ e.qualification check_389391b7d573_15.aspect check_389391b7d573_15.conduct = .no) :=
  outcomes check_389391b7d573_15 e
example : tests check_389391b7d573_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十四条（节选）　复议机关应当在法定的复议期限内作出复议决定。
义务限定核对·时间地点或场合
-/
def check_78251c3ff5b0_24 : Rule :=
  ⟨"复议机关应当", .occasion, "在法定的复议期限内作出复议决定"⟩
theorem rule_78251c3ff5b0_24 (e : Evidence) :
    (review check_78251c3ff5b0_24 e = .matched ↔
      e.scope check_78251c3ff5b0_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_78251c3ff5b0_24.conduct = .yes ∧ e.qualification check_78251c3ff5b0_24.aspect check_78251c3ff5b0_24.conduct = .yes) ∧
    (review check_78251c3ff5b0_24 e = .wrongQualification ↔
      e.scope check_78251c3ff5b0_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_78251c3ff5b0_24.conduct = .yes ∧ e.qualification check_78251c3ff5b0_24.aspect check_78251c3ff5b0_24.conduct = .no) :=
  outcomes check_78251c3ff5b0_24 e
example : tests check_78251c3ff5b0_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十三条（节选）　当事人应当在十五日内到指定的道路运输管理机构接受处理。
义务限定核对·时间地点或场合
-/
def check_80f6237fcd7d_33 : Rule :=
  ⟨"当事人应当", .occasion, "在十五日内到指定的道路运输管理机构接受处理"⟩
theorem rule_80f6237fcd7d_33 (e : Evidence) :
    (review check_80f6237fcd7d_33 e = .matched ↔
      e.scope check_80f6237fcd7d_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_80f6237fcd7d_33.conduct = .yes ∧ e.qualification check_80f6237fcd7d_33.aspect check_80f6237fcd7d_33.conduct = .yes) ∧
    (review check_80f6237fcd7d_33 e = .wrongQualification ↔
      e.scope check_80f6237fcd7d_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_80f6237fcd7d_33.conduct = .yes ∧ e.qualification check_80f6237fcd7d_33.aspect check_80f6237fcd7d_33.conduct = .no) :=
  outcomes check_80f6237fcd7d_33 e
example : tests check_80f6237fcd7d_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
