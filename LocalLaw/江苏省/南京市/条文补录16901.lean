import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第四十七条（节选）　公共客运经营者应当落实生产安全责任制，履行下列生产安全职责：（一）制定生产安全规章制度，对从业人员进行生产安全培训；（二）定期检查维护运营车辆及安全设施，保持其技术状况良好，保证安全设施投入，逐步配备车载定位终端和摄像设备；
按共同前提逐项核对前两项归属
-/
def check_ea838167428b_47 : Rule :=
  ⟨"公共客运经营者应当落实生产安全责任制，履行下列生产安全职责", .member, "制定生产安全规章制度，对从业人员进行生产安全培训", "定期检查维护运营车辆及安全设施，保持其技术状况良好，保证安全设施投入，逐步配备车载定位终端和摄像设备"⟩
theorem rule_ea838167428b_47 (e : Evidence) (i : Position) :
    review check_ea838167428b_47 e i = .listed ↔
    e.applies check_ea838167428b_47 i (words check_ea838167428b_47 i) = .yes ∧
    e.fact check_ea838167428b_47 i (words check_ea838167428b_47 i) = .yes :=
  positive_iff check_ea838167428b_47 e i
example : tests check_ea838167428b_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第七十一条（节选）　本条例下列用语的含义：（一）公共汽车客运是指：公共汽车、公共电车按照规定的线路、站点、收费标准和方式，为社会公众提供客运服务的经营活动。（二）出租汽车客运是指：利用小型客车，按照乘客意愿提供客运服务，并且按照规定的标准和方式收费的经营活动。
按共同前提逐项核对前两项归属
-/
def check_ea838167428b_71 : Rule :=
  ⟨"本条例下列用语的含义", .member, "公共汽车客运是指：公共汽车、公共电车按照规定的线路、站点、收费标准和方式，为社会公众提供客运服务的经营活动", "出租汽车客运是指：利用小型客车，按照乘客意愿提供客运服务，并且按照规定的标准和方式收费的经营活动"⟩
theorem rule_ea838167428b_71 (e : Evidence) (i : Position) :
    review check_ea838167428b_71 e i = .listed ↔
    e.applies check_ea838167428b_71 i (words check_ea838167428b_71 i) = .yes ∧
    e.fact check_ea838167428b_71 i (words check_ea838167428b_71 i) = .yes :=
  positive_iff check_ea838167428b_71 e i
example : tests check_ea838167428b_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第二十条（节选）　农田水利工程的管理范围按照下列标准划定并向社会公告：（一）农村河道：通江河道、秦淮河一级支流、滁河分洪河道及其一级支流，背水坡堤脚外十米以上二十米以内；通湖河道，背水坡堤脚外十米以内；河道无堤防河段，按照坡肩线外延五米以上十米以内或者设计洪水位、历史最高洪水位确定。（二）中型涵闸、泵站：上下游河道各二百米以上五百米以内，建筑物外缘起左右两侧各五十米以上二百米以内。
按共同前提逐项核对前两项归属
-/
def check_48671c1c494c_20 : Rule :=
  ⟨"农田水利工程的管理范围按照下列标准划定并向社会公告", .member, "农村河道：通江河道、秦淮河一级支流、滁河分洪河道及其一级支流，背水坡堤脚外十米以上二十米以内；通湖河道，背水坡堤脚外十米以内；河道无堤防河段，按照坡肩线外延五米以上十米以内或者设计洪水位、历史最高洪水位确定", "中型涵闸、泵站：上下游河道各二百米以上五百米以内，建筑物外缘起左右两侧各五十米以上二百米以内"⟩
theorem rule_48671c1c494c_20 (e : Evidence) (i : Position) :
    review check_48671c1c494c_20 e i = .listed ↔
    e.applies check_48671c1c494c_20 i (words check_48671c1c494c_20 i) = .yes ∧
    e.fact check_48671c1c494c_20 i (words check_48671c1c494c_20 i) = .yes :=
  positive_iff check_48671c1c494c_20 e i
example : tests check_48671c1c494c_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第五十八条（节选）　本条例所称城市绿地指已建成和在建的绿地，以及城市规划确定的绿地，包括:（一）公园绿地:指向公众开放，以游览休憩为主要功能兼具生态、美化、防灾等作用的绿地；（二）生产绿地:指为城市绿化生产苗木、草坪、花卉和种子的苗圃、草圃、花圃等；
按共同前提逐项核对前两项归属
-/
def check_6b6011b9f5ed_58 : Rule :=
  ⟨"本条例所称城市绿地指已建成和在建的绿地，以及城市规划确定的绿地，包括", .member, "公园绿地:指向公众开放，以游览休憩为主要功能兼具生态、美化、防灾等作用的绿地", "生产绿地:指为城市绿化生产苗木、草坪、花卉和种子的苗圃、草圃、花圃等"⟩
theorem rule_6b6011b9f5ed_58 (e : Evidence) (i : Position) :
    review check_6b6011b9f5ed_58 e i = .listed ↔
    e.applies check_6b6011b9f5ed_58 i (words check_6b6011b9f5ed_58 i) = .yes ∧
    e.fact check_6b6011b9f5ed_58 i (words check_6b6011b9f5ed_58 i) = .yes :=
  positive_iff check_6b6011b9f5ed_58 e i
example : tests check_6b6011b9f5ed_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十八条（节选）　有关单位应当依照法律、法规和国家标准或者行业标准，将危险化学品储存在专用仓库或者中间仓库、储罐、室内（外）储存柜等储存设施内，并遵守下列规定：（一）禁止在危险化学品储存柜内进行危险化学品分（换）装、拆分、开箱（袋）、开桶（瓶）或者调配等作业；（二）剧毒化学品应当在专用储存设施内存放，并实行双人收发、双人保管等制度；
按共同前提逐项核对前两项归属
-/
def check_6ccc1caf355f_28 : Rule :=
  ⟨"有关单位应当依照法律、法规和国家标准或者行业标准，将危险化学品储存在专用仓库或者中间仓库、储罐、室内（外）储存柜等储存设施内，并遵守下列规定", .member, "禁止在危险化学品储存柜内进行危险化学品分（换）装、拆分、开箱（袋）、开桶（瓶）或者调配等作业", "剧毒化学品应当在专用储存设施内存放，并实行双人收发、双人保管等制度"⟩
theorem rule_6ccc1caf355f_28 (e : Evidence) (i : Position) :
    review check_6ccc1caf355f_28 e i = .listed ↔
    e.applies check_6ccc1caf355f_28 i (words check_6ccc1caf355f_28 i) = .yes ∧
    e.fact check_6ccc1caf355f_28 i (words check_6ccc1caf355f_28 i) = .yes :=
  positive_iff check_6ccc1caf355f_28 e i
example : tests check_6ccc1caf355f_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十二条（节选）　既有建设不符合消防安全要求的，区人民政府和江北新区管理机构应当采取下列措施处理：（一）对不符合城市消防安全布局的易燃易爆危险品生产、经营、储存场所等重大火灾危险源，组织限期搬迁或者改变用途；（二）实施城市更新等活动应当优先安排易燃建筑密集区的改建；
按共同前提逐项核对前两项归属
-/
def check_46663b52e1c9_32 : Rule :=
  ⟨"既有建设不符合消防安全要求的，区人民政府和江北新区管理机构应当采取下列措施处理", .member, "对不符合城市消防安全布局的易燃易爆危险品生产、经营、储存场所等重大火灾危险源，组织限期搬迁或者改变用途", "实施城市更新等活动应当优先安排易燃建筑密集区的改建"⟩
theorem rule_46663b52e1c9_32 (e : Evidence) (i : Position) :
    review check_46663b52e1c9_32 e i = .listed ↔
    e.applies check_46663b52e1c9_32 i (words check_46663b52e1c9_32 i) = .yes ∧
    e.fact check_46663b52e1c9_32 i (words check_46663b52e1c9_32 i) = .yes :=
  positive_iff check_46663b52e1c9_32 e i
example : tests check_46663b52e1c9_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第九条（节选）　指导委员会办公室开展工作可以采取下列方式：（一）查阅、收集或者要求有关单位提供与预防职务犯罪有关的资料和信息，但是涉及国家秘密、商业秘密或者公民隐私的，应当按照有关法律的规定办理；（二）指导、监督国家机关、人民团体、国有公司、国有控股公司、国有企业事业单位制定实施预防职务犯罪工作计划和具体措施；
按共同前提逐项核对前两项归属
-/
def check_05ec6cf29c2d_9 : Rule :=
  ⟨"指导委员会办公室开展工作可以采取下列方式", .member, "查阅、收集或者要求有关单位提供与预防职务犯罪有关的资料和信息，但是涉及国家秘密、商业秘密或者公民隐私的，应当按照有关法律的规定办理", "指导、监督国家机关、人民团体、国有公司、国有控股公司、国有企业事业单位制定实施预防职务犯罪工作计划和具体措施"⟩
theorem rule_05ec6cf29c2d_9 (e : Evidence) (i : Position) :
    review check_05ec6cf29c2d_9 e i = .listed ↔
    e.applies check_05ec6cf29c2d_9 i (words check_05ec6cf29c2d_9 i) = .yes ∧
    e.fact check_05ec6cf29c2d_9 i (words check_05ec6cf29c2d_9 i) = .yes :=
  positive_iff check_05ec6cf29c2d_9 e i
example : tests check_05ec6cf29c2d_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
