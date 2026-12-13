import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二十一条（节选）　机动车停放者在公共停车场停车时应当遵守下列规定：（一）遵守停车场管理制度，服从工作人员指挥，有序停放车辆；（二）不得损坏停车场设施、设备；
按引导语核对前两项的归属
-/
def check_afc6089e8fc8_21 : Rule :=
  ⟨"机动车停放者在公共停车场停车时应当遵守下列规定", .member, "遵守停车场管理制度，服从工作人员指挥，有序停放车辆", "不得损坏停车场设施、设备"⟩
theorem rule_afc6089e8fc8_21 (e : Evidence) (i : Position) :
    review check_afc6089e8fc8_21 e i = .listed ↔
    e.applies check_afc6089e8fc8_21 i (words check_afc6089e8fc8_21 i) = .yes ∧
    e.fact check_afc6089e8fc8_21 i (words check_afc6089e8fc8_21 i) = .yes :=
  positive_iff check_afc6089e8fc8_21 e i
example : tests check_afc6089e8fc8_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第十五条（节选）　在驾驶（操作）农业机械时，禁止下列行为：（一）驾驶（操作）与准驾机型不符的农业机械；（二）将农业机械交给未取得农业机械驾驶（操作）证、驾驶（操作）证被吊销或者被暂扣期间的人员驾驶（操作）；
按引导语核对前两项禁止事项
-/
def check_98023ace6ed6_15 : Rule :=
  ⟨"在驾驶（操作）农业机械时，禁止下列行为", .ban, "驾驶（操作）与准驾机型不符的农业机械", "将农业机械交给未取得农业机械驾驶（操作）证、驾驶（操作）证被吊销或者被暂扣期间的人员驾驶（操作）"⟩
theorem rule_98023ace6ed6_15 (e : Evidence) (i : Position) :
    review check_98023ace6ed6_15 e i = .prohibited ↔
    e.applies check_98023ace6ed6_15 i (words check_98023ace6ed6_15 i) = .yes ∧
    e.fact check_98023ace6ed6_15 i (words check_98023ace6ed6_15 i) = .yes :=
  positive_iff check_98023ace6ed6_15 e i
example : tests check_98023ace6ed6_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第十六条（节选）　申请从事网约车平台公司经营的，应当符合以下条件：（一）具有企业法人资格；（二）具有经网约车平台公司注册地省级交通运输主管部门商同级通信、公安、税务、网信、人民银行等部门认定的线上服务能力；
按引导语核对前两项义务
-/
def check_c6581baf50d3_16 : Rule :=
  ⟨"申请从事网约车平台公司经营的，应当符合以下条件", .must, "具有企业法人资格", "具有经网约车平台公司注册地省级交通运输主管部门商同级通信、公安、税务、网信、人民银行等部门认定的线上服务能力"⟩
theorem rule_c6581baf50d3_16 (e : Evidence) (i : Position) :
    review check_c6581baf50d3_16 e i = .fulfilled ↔
    e.applies check_c6581baf50d3_16 i (words check_c6581baf50d3_16 i) = .yes ∧
    e.fact check_c6581baf50d3_16 i (words check_c6581baf50d3_16 i) = .yes :=
  positive_iff check_c6581baf50d3_16 e i
example : tests check_c6581baf50d3_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第二十二条（节选）　出租汽车驾驶员应当遵守下列规定：（一）随车携带驾驶证、行驶证、道路运输证、从业资格证；（二）车辆状况、车容车貌符合规定；
按引导语核对前两项义务
-/
def check_c6581baf50d3_22 : Rule :=
  ⟨"出租汽车驾驶员应当遵守下列规定", .must, "随车携带驾驶证、行驶证、道路运输证、从业资格证", "车辆状况、车容车貌符合规定"⟩
theorem rule_c6581baf50d3_22 (e : Evidence) (i : Position) :
    review check_c6581baf50d3_22 e i = .fulfilled ↔
    e.applies check_c6581baf50d3_22 i (words check_c6581baf50d3_22 i) = .yes ∧
    e.fact check_c6581baf50d3_22 i (words check_c6581baf50d3_22 i) = .yes :=
  positive_iff check_c6581baf50d3_22 e i
example : tests check_c6581baf50d3_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第二十三条（节选）　出租汽车驾驶员遇到下列特殊情形时，应当按照下列方式办理：（一）乘客对服务不满意时，虚心听取批评意见；（二）发现乘客遗失财物，及时归还失主；无法找到失主的，及时送交所属企业或者公安、交通运输等有关部门处理，不得私自留存；
按引导语核对前两项的归属
-/
def check_c6581baf50d3_23 : Rule :=
  ⟨"出租汽车驾驶员遇到下列特殊情形时，应当按照下列方式办理", .member, "乘客对服务不满意时，虚心听取批评意见", "发现乘客遗失财物，及时归还失主；无法找到失主的，及时送交所属企业或者公安、交通运输等有关部门处理，不得私自留存"⟩
theorem rule_c6581baf50d3_23 (e : Evidence) (i : Position) :
    review check_c6581baf50d3_23 e i = .listed ↔
    e.applies check_c6581baf50d3_23 i (words check_c6581baf50d3_23 i) = .yes ∧
    e.fact check_c6581baf50d3_23 i (words check_c6581baf50d3_23 i) = .yes :=
  positive_iff check_c6581baf50d3_23 e i
example : tests check_c6581baf50d3_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第三十五条（节选）　除本条例第二十二条规定的事项外，常务委员会可以按照本条例第九条的规定，就下列事项制定地方性法规：（一）为执行法律、行政法规、本省地方性法规的规定，需要根据本行政区域的实际情况作具体规定的；（二）属于本市地方性事务，需要制定地方性法规的；
按引导语核对前两项的归属
-/
def check_c2deb917b3d7_35 : Rule :=
  ⟨"除本条例第二十二条规定的事项外，常务委员会可以按照本条例第九条的规定，就下列事项制定地方性法规", .member, "为执行法律、行政法规、本省地方性法规的规定，需要根据本行政区域的实际情况作具体规定的", "属于本市地方性事务，需要制定地方性法规的"⟩
theorem rule_c2deb917b3d7_35 (e : Evidence) (i : Position) :
    review check_c2deb917b3d7_35 e i = .listed ↔
    e.applies check_c2deb917b3d7_35 i (words check_c2deb917b3d7_35 i) = .yes ∧
    e.fact check_c2deb917b3d7_35 i (words check_c2deb917b3d7_35 i) = .yes :=
  positive_iff check_c2deb917b3d7_35 e i
example : tests check_c2deb917b3d7_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第十二条（节选）　城乡网格化服务管理工作主要包括下列事项：（一）宣传法律、法规和国家方针政策；（二）依法采集、登记、核实网格内的实有人口、房屋、单位、标准地址等基础数据、动态信息；
按引导语核对前两项的归属
-/
def check_82a0736ffbda_12 : Rule :=
  ⟨"城乡网格化服务管理工作主要包括下列事项", .member, "宣传法律、法规和国家方针政策", "依法采集、登记、核实网格内的实有人口、房屋、单位、标准地址等基础数据、动态信息"⟩
theorem rule_82a0736ffbda_12 (e : Evidence) (i : Position) :
    review check_82a0736ffbda_12 e i = .listed ↔
    e.applies check_82a0736ffbda_12 i (words check_82a0736ffbda_12 i) = .yes ∧
    e.fact check_82a0736ffbda_12 i (words check_82a0736ffbda_12 i) = .yes :=
  positive_iff check_82a0736ffbda_12 e i
example : tests check_82a0736ffbda_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十六条（节选）　县（市）、区人民政府及其有关部门、中小学（幼儿园）违反本条例规定，有下列情形之一的，由上级人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定制定、落实教育现代化建设、教师培养培训、教师权益保障等政策措施；（二）未采取措施加强安全管理。
按引导语核对前两项的归属
-/
def check_66676db82969_46 : Rule :=
  ⟨"县（市）、区人民政府及其有关部门、中小学（幼儿园）违反本条例规定，有下列情形之一的，由上级人民政府或者有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照本条例规定制定、落实教育现代化建设、教师培养培训、教师权益保障等政策措施", "未采取措施加强安全管理"⟩
theorem rule_66676db82969_46 (e : Evidence) (i : Position) :
    review check_66676db82969_46 e i = .listed ↔
    e.applies check_66676db82969_46 i (words check_66676db82969_46 i) = .yes ∧
    e.fact check_66676db82969_46 i (words check_66676db82969_46 i) = .yes :=
  positive_iff check_66676db82969_46 e i
example : tests check_66676db82969_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第四十九条（节选）　教师违反本条例规定，有下列情形之一的，由教育主管部门或者所在中小学（幼儿园）根据情节轻重，依法给予处分；构成犯罪的，依法追究刑事责任：（一）在课堂、论坛、讲座上或者利用信息网络以及其他渠道发表、转发违反党和国家政策的观点，或者编造、散布虚假信息、不良信息；（二）歧视、侮辱学生，虐待、伤害学生；
按引导语核对前两项的归属
-/
def check_66676db82969_49 : Rule :=
  ⟨"教师违反本条例规定，有下列情形之一的，由教育主管部门或者所在中小学（幼儿园）根据情节轻重，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "在课堂、论坛、讲座上或者利用信息网络以及其他渠道发表、转发违反党和国家政策的观点，或者编造、散布虚假信息、不良信息", "歧视、侮辱学生，虐待、伤害学生"⟩
theorem rule_66676db82969_49 (e : Evidence) (i : Position) :
    review check_66676db82969_49 e i = .listed ↔
    e.applies check_66676db82969_49 i (words check_66676db82969_49 i) = .yes ∧
    e.fact check_66676db82969_49 i (words check_66676db82969_49 i) = .yes :=
  positive_iff check_66676db82969_49 e i
example : tests check_66676db82969_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第二十一条（节选）　生产经营单位应当建立重大危险源管理制度，采取下列管理措施：（一）对重大危险源登记建档；（二）定期进行检测、评估；
按引导语核对前两项义务
-/
def check_5de143724a26_21 : Rule :=
  ⟨"生产经营单位应当建立重大危险源管理制度，采取下列管理措施", .must, "对重大危险源登记建档", "定期进行检测、评估"⟩
theorem rule_5de143724a26_21 (e : Evidence) (i : Position) :
    review check_5de143724a26_21 e i = .fulfilled ↔
    e.applies check_5de143724a26_21 i (words check_5de143724a26_21 i) = .yes ∧
    e.fact check_5de143724a26_21 i (words check_5de143724a26_21 i) = .yes :=
  positive_iff check_5de143724a26_21 e i
example : tests check_5de143724a26_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第五十一条（节选）　本条例下列用语的含义：（一）危险房屋，是指结构已严重损坏或承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋。（二）毗邻建筑物，是指结构相连或具有共有、共用设备和附属建筑，而为不同所有人所有的建筑。
按引导语核对前两项的归属
-/
def check_63d14417e4a3_51 : Rule :=
  ⟨"本条例下列用语的含义", .member, "危险房屋，是指结构已严重损坏或承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋", "毗邻建筑物，是指结构相连或具有共有、共用设备和附属建筑，而为不同所有人所有的建筑"⟩
theorem rule_63d14417e4a3_51 (e : Evidence) (i : Position) :
    review check_63d14417e4a3_51 e i = .listed ↔
    e.applies check_63d14417e4a3_51 i (words check_63d14417e4a3_51 i) = .yes ∧
    e.fact check_63d14417e4a3_51 i (words check_63d14417e4a3_51 i) = .yes :=
  positive_iff check_63d14417e4a3_51 e i
example : tests check_63d14417e4a3_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第二十二条（节选）　矿山开采、宕口修复等，应当采取下列扬尘污染防治措施：（一）实施分区作业，废石、废渣、泥土等集中堆放，并采取设置围挡、防尘网或者防尘布等措施；（二）施工便道进行硬化或者铺装处理，并及时清扫、洒水；
按引导语核对前两项义务
-/
def check_daf7360b461e_22 : Rule :=
  ⟨"矿山开采、宕口修复等，应当采取下列扬尘污染防治措施", .must, "实施分区作业，废石、废渣、泥土等集中堆放，并采取设置围挡、防尘网或者防尘布等措施", "施工便道进行硬化或者铺装处理，并及时清扫、洒水"⟩
theorem rule_daf7360b461e_22 (e : Evidence) (i : Position) :
    review check_daf7360b461e_22 e i = .fulfilled ↔
    e.applies check_daf7360b461e_22 i (words check_daf7360b461e_22 i) = .yes ∧
    e.fact check_daf7360b461e_22 i (words check_daf7360b461e_22 i) = .yes :=
  positive_iff check_daf7360b461e_22 e i
example : tests check_daf7360b461e_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第四十四条（节选）　本条例下列用语的含义：（一）排水，是指生产污水、生活污水和大气降水接纳、输送、处理、排放的行为。（二）排水户，是指从事工业、建筑、餐饮、医疗等活动，向排水设施排放污水的企业事业单位、个体工商户。
按引导语核对前两项的归属
-/
def check_a5a38bfea25f_44 : Rule :=
  ⟨"本条例下列用语的含义", .member, "排水，是指生产污水、生活污水和大气降水接纳、输送、处理、排放的行为", "排水户，是指从事工业、建筑、餐饮、医疗等活动，向排水设施排放污水的企业事业单位、个体工商户"⟩
theorem rule_a5a38bfea25f_44 (e : Evidence) (i : Position) :
    review check_a5a38bfea25f_44 e i = .listed ↔
    e.applies check_a5a38bfea25f_44 i (words check_a5a38bfea25f_44 i) = .yes ∧
    e.fact check_a5a38bfea25f_44 i (words check_a5a38bfea25f_44 i) = .yes :=
  positive_iff check_a5a38bfea25f_44 e i
example : tests check_a5a38bfea25f_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第九条（节选）　市人民政府及其有关部门应当按照长三角一体化发展战略要求，发挥苏皖鲁豫省际交界地区区域中心城市区位优势，与相关城市加强数据领域区域协同：（一）建立以需求清单、责任清单和数据资源目录为基础的数据共享机制，推动数据有效流通和开发应用；（二）推动数字认证体系、电子证照等跨区域互认互通，支撑政务服务和城市运行管理跨区域协同；
按引导语核对前两项的归属
-/
def check_bbd1aecc70a7_9 : Rule :=
  ⟨"市人民政府及其有关部门应当按照长三角一体化发展战略要求，发挥苏皖鲁豫省际交界地区区域中心城市区位优势，与相关城市加强数据领域区域协同", .member, "建立以需求清单、责任清单和数据资源目录为基础的数据共享机制，推动数据有效流通和开发应用", "推动数字认证体系、电子证照等跨区域互认互通，支撑政务服务和城市运行管理跨区域协同"⟩
theorem rule_bbd1aecc70a7_9 (e : Evidence) (i : Position) :
    review check_bbd1aecc70a7_9 e i = .listed ↔
    e.applies check_bbd1aecc70a7_9 i (words check_bbd1aecc70a7_9 i) = .yes ∧
    e.fact check_bbd1aecc70a7_9 i (words check_bbd1aecc70a7_9 i) = .yes :=
  positive_iff check_bbd1aecc70a7_9 e i
example : tests check_bbd1aecc70a7_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第五十二条（节选）　本条例中下列用语的含义：（一）公共管理和服务机构，是指本市国家机关、法律法规授权的具有管理公共事务职能的组织和教育、医疗、供水、供电、供气、供热、交通运输、文化旅游、体育、环境保护等公共企业事业单位。（二）公共数据，是指公共管理和服务机构依法履行职责或者提供公共服务过程中收集、产生的数据，以及国家和省派驻本市的机关或者派出机构根据本市应用需求提供的数据。
按引导语核对前两项的归属
-/
def check_bbd1aecc70a7_52 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "公共管理和服务机构，是指本市国家机关、法律法规授权的具有管理公共事务职能的组织和教育、医疗、供水、供电、供气、供热、交通运输、文化旅游、体育、环境保护等公共企业事业单位", "公共数据，是指公共管理和服务机构依法履行职责或者提供公共服务过程中收集、产生的数据，以及国家和省派驻本市的机关或者派出机构根据本市应用需求提供的数据"⟩
theorem rule_bbd1aecc70a7_52 (e : Evidence) (i : Position) :
    review check_bbd1aecc70a7_52 e i = .listed ↔
    e.applies check_bbd1aecc70a7_52 i (words check_bbd1aecc70a7_52 i) = .yes ∧
    e.fact check_bbd1aecc70a7_52 i (words check_bbd1aecc70a7_52 i) = .yes :=
  positive_iff check_bbd1aecc70a7_52 e i
example : tests check_bbd1aecc70a7_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十二条（节选）　公民应当维护公共环境卫生，遵守下列行为规范:（一）不随地吐痰、便溺，不乱扔垃圾、杂物；（二）在公共场所指定位置发布信息，不随意涂写、刻画、张贴；
按引导语核对前两项义务
-/
def check_ff3fe3fcde9a_12 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列行为规范", .must, "不随地吐痰、便溺，不乱扔垃圾、杂物", "在公共场所指定位置发布信息，不随意涂写、刻画、张贴"⟩
theorem rule_ff3fe3fcde9a_12 (e : Evidence) (i : Position) :
    review check_ff3fe3fcde9a_12 e i = .fulfilled ↔
    e.applies check_ff3fe3fcde9a_12 i (words check_ff3fe3fcde9a_12 i) = .yes ∧
    e.fact check_ff3fe3fcde9a_12 i (words check_ff3fe3fcde9a_12 i) = .yes :=
  positive_iff check_ff3fe3fcde9a_12 e i
example : tests check_ff3fe3fcde9a_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十三条（节选）　公民应当维护社区公共文明，遵守下列行为规范：（一）合理使用共用区域，不占用公共空间，不违法搭建建（构）筑物；（二）爱护公共座椅、健身器材、绿化带、车位等公共设施，不乱拉绳晾晒；
按引导语核对前两项义务
-/
def check_ff3fe3fcde9a_13 : Rule :=
  ⟨"公民应当维护社区公共文明，遵守下列行为规范", .must, "合理使用共用区域，不占用公共空间，不违法搭建建（构）筑物", "爱护公共座椅、健身器材、绿化带、车位等公共设施，不乱拉绳晾晒"⟩
theorem rule_ff3fe3fcde9a_13 (e : Evidence) (i : Position) :
    review check_ff3fe3fcde9a_13 e i = .fulfilled ↔
    e.applies check_ff3fe3fcde9a_13 i (words check_ff3fe3fcde9a_13 i) = .yes ∧
    e.fact check_ff3fe3fcde9a_13 i (words check_ff3fe3fcde9a_13 i) = .yes :=
  positive_iff check_ff3fe3fcde9a_13 e i
example : tests check_ff3fe3fcde9a_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十四条（节选）　公民应当文明生活，遵守下列行为规范:（一）婚礼喜庆活动遵守城市市容和交通管理等规定，禁止从事违背公序良俗，侵犯他人人格尊严、权益的行为；（二）丧事祭奠活动应当维护公共秩序和公共卫生安全，禁止进行淫秽、色情表演；
按引导语核对前两项的归属
-/
def check_ff3fe3fcde9a_14 : Rule :=
  ⟨"公民应当文明生活，遵守下列行为规范", .member, "婚礼喜庆活动遵守城市市容和交通管理等规定，禁止从事违背公序良俗，侵犯他人人格尊严、权益的行为", "丧事祭奠活动应当维护公共秩序和公共卫生安全，禁止进行淫秽、色情表演"⟩
theorem rule_ff3fe3fcde9a_14 (e : Evidence) (i : Position) :
    review check_ff3fe3fcde9a_14 e i = .listed ↔
    e.applies check_ff3fe3fcde9a_14 i (words check_ff3fe3fcde9a_14 i) = .yes ∧
    e.fact check_ff3fe3fcde9a_14 i (words check_ff3fe3fcde9a_14 i) = .yes :=
  positive_iff check_ff3fe3fcde9a_14 e i
example : tests check_ff3fe3fcde9a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第二十五条（节选）　采供血机构应当建立采供血信息公开制度，向社会公布下列信息：（一）采供血机构执业登记情况；（二）献血站（点）、流动献血车位置和服务时间；
按引导语核对前两项的归属
-/
def check_5990905d99be_25 : Rule :=
  ⟨"采供血机构应当建立采供血信息公开制度，向社会公布下列信息", .member, "采供血机构执业登记情况", "献血站（点）、流动献血车位置和服务时间"⟩
theorem rule_5990905d99be_25 (e : Evidence) (i : Position) :
    review check_5990905d99be_25 e i = .listed ↔
    e.applies check_5990905d99be_25 i (words check_5990905d99be_25 i) = .yes ∧
    e.fact check_5990905d99be_25 i (words check_5990905d99be_25 i) = .yes :=
  positive_iff check_5990905d99be_25 e i
example : tests check_5990905d99be_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十九条（节选）　相关部门、单位和残疾人联合会及其工作人员违反条例规定，有下列情形之一的，由有权单位责令改正；对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）对符合条件的申请事项不予受理的；（二）对符合条件的申请不予批准的；
按引导语核对前两项的归属
-/
def check_77dfcd2e29d2_29 : Rule :=
  ⟨"相关部门、单位和残疾人联合会及其工作人员违反条例规定，有下列情形之一的，由有权单位责令改正；对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "对符合条件的申请事项不予受理的", "对符合条件的申请不予批准的"⟩
theorem rule_77dfcd2e29d2_29 (e : Evidence) (i : Position) :
    review check_77dfcd2e29d2_29 e i = .listed ↔
    e.applies check_77dfcd2e29d2_29 i (words check_77dfcd2e29d2_29 i) = .yes ∧
    e.fact check_77dfcd2e29d2_29 i (words check_77dfcd2e29d2_29 i) = .yes :=
  positive_iff check_77dfcd2e29d2_29 e i
example : tests check_77dfcd2e29d2_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第四十七条（节选）　消防救援机构、公安派出所及其工作人员应当依法履行职务，不得有下列情形：（一）在监督检查、行政许可、行政处罚、火灾事故调查、消防产品监督等工作中谋取不正当利益；（二）指定或者变相指定消防产品，消防技术服务机构，消防工程施工、设计单位；
按引导语核对前两项的归属
-/
def check_87418de26d2b_47 : Rule :=
  ⟨"消防救援机构、公安派出所及其工作人员应当依法履行职务，不得有下列情形", .member, "在监督检查、行政许可、行政处罚、火灾事故调查、消防产品监督等工作中谋取不正当利益", "指定或者变相指定消防产品，消防技术服务机构，消防工程施工、设计单位"⟩
theorem rule_87418de26d2b_47 (e : Evidence) (i : Position) :
    review check_87418de26d2b_47 e i = .listed ↔
    e.applies check_87418de26d2b_47 i (words check_87418de26d2b_47 i) = .yes ∧
    e.fact check_87418de26d2b_47 i (words check_87418de26d2b_47 i) = .yes :=
  positive_iff check_87418de26d2b_47 e i
example : tests check_87418de26d2b_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第二十三条（节选）　行政执法人员有下列情形之一的，所在的行政执法部门应当暂扣其行政执法证件，并视情节轻重，给予离岗培训、调离执法岗位等处理；依法应当给予行政处分的，由其所在的行政执法部门或者行政监察机关给予行政处分；构成刑事犯罪的，移交司法机关处理：（一）利用职权谋取私利的；（二）失职、越权或者滥用职权的；
按引导语核对前两项的归属
-/
def check_e3947e19bafc_23 : Rule :=
  ⟨"行政执法人员有下列情形之一的，所在的行政执法部门应当暂扣其行政执法证件，并视情节轻重，给予离岗培训、调离执法岗位等处理；依法应当给予行政处分的，由其所在的行政执法部门或者行政监察机关给予行政处分；构成刑事犯罪的，移交司法机关处理", .member, "利用职权谋取私利的", "失职、越权或者滥用职权的"⟩
theorem rule_e3947e19bafc_23 (e : Evidence) (i : Position) :
    review check_e3947e19bafc_23 e i = .listed ↔
    e.applies check_e3947e19bafc_23 i (words check_e3947e19bafc_23 i) = .yes ∧
    e.fact check_e3947e19bafc_23 i (words check_e3947e19bafc_23 i) = .yes :=
  positive_iff check_e3947e19bafc_23 e i
example : tests check_e3947e19bafc_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第二十九条（节选）　轨道交通经营单位应当提供以下信息服务：（一）在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价信息；（二）在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息；
按引导语核对前两项义务
-/
def check_9394495c249c_29 : Rule :=
  ⟨"轨道交通经营单位应当提供以下信息服务", .must, "在车站醒目位置公布首末班车时间、轨道交通线网示意图、进出站指示、换乘指示和票价信息", "在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息"⟩
theorem rule_9394495c249c_29 (e : Evidence) (i : Position) :
    review check_9394495c249c_29 e i = .fulfilled ↔
    e.applies check_9394495c249c_29 i (words check_9394495c249c_29 i) = .yes ∧
    e.fact check_9394495c249c_29 i (words check_9394495c249c_29 i) = .yes :=
  positive_iff check_9394495c249c_29 e i
example : tests check_9394495c249c_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第三十九条（节选）　在车站或者其他轨道交通设施内，禁止下列影响轨道交通公共场所内环境卫生、运营秩序的行为：（一）吸烟，点燃明火，随地吐痰、便溺、吐口香糖，乱扔果皮、纸屑等废弃物；（二）操控移动、滑翔、飞行的玩具以及其他物品；
按引导语核对前两项禁止事项
-/
def check_9394495c249c_39 : Rule :=
  ⟨"在车站或者其他轨道交通设施内，禁止下列影响轨道交通公共场所内环境卫生、运营秩序的行为", .ban, "吸烟，点燃明火，随地吐痰、便溺、吐口香糖，乱扔果皮、纸屑等废弃物", "操控移动、滑翔、飞行的玩具以及其他物品"⟩
theorem rule_9394495c249c_39 (e : Evidence) (i : Position) :
    review check_9394495c249c_39 e i = .prohibited ↔
    e.applies check_9394495c249c_39 i (words check_9394495c249c_39 i) = .yes ∧
    e.fact check_9394495c249c_39 i (words check_9394495c249c_39 i) = .yes :=
  positive_iff check_9394495c249c_39 e i
example : tests check_9394495c249c_39 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
