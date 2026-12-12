import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第五条（节选）　人大街道工委应当协助开展下列立法工作：（一）收集地方立法项目建议；（二）收集法律、法规草案的修改意见建议；（三）配合开展地方立法调研、立法听证、立法后评估等工作；（四）收集法律、法规实施中的问题和意见建议；（五）其他立法相关工作。
逐项履行核对
-/
def check_896356ca6346_5 : Rule := ⟨.duty, "人大街道工委应当协助开展下列立法工作：", ["收集地方立法项目建议", "收集法律、法规草案的修改意见建议", "配合开展地方立法调研、立法听证、立法后评估等工作", "收集法律、法规实施中的问题和意见建议", "其他立法相关工作"]⟩
theorem rule_896356ca6346_5 (e : Evidence) (k : Nat) (s : String) (h : check_896356ca6346_5.items[k]? = some s) :
    (review check_896356ca6346_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_896356ca6346_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_896356ca6346_5 e k s h, applicable check_896356ca6346_5 e k s h⟩
example : probes check_896356ca6346_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第十八条（节选）　石油勘探、开发、储运等企业应当加强新技术的开发和应用，采取下列措施减少大气污染：（一）对石油开发作业产生的套管气和其他可燃性气体进行回收、处理;（二）对联合站、接转站、计量站、注水站、钻井废液处理站、作业废液处理站采取必要措施防止物料渗漏、溢流;（三）油气集输采用密闭集输工艺的，按照规定安装套管气回收装置;（四）对原油储罐设置浮顶罐或者采取其他措施减少油气无组织排放。
逐项履行核对
-/
def check_d3d6930a6fa9_18 : Rule := ⟨.duty, "石油勘探、开发、储运等企业应当加强新技术的开发和应用，采取下列措施减少大气污染：", ["对石油开发作业产生的套管气和其他可燃性气体进行回收、处理", "对联合站、接转站、计量站、注水站、钻井废液处理站、作业废液处理站采取必要措施防止物料渗漏、溢流", "油气集输采用密闭集输工艺的，按照规定安装套管气回收装置", "对原油储罐设置浮顶罐或者采取其他措施减少油气无组织排放"]⟩
theorem rule_d3d6930a6fa9_18 (e : Evidence) (k : Nat) (s : String) (h : check_d3d6930a6fa9_18.items[k]? = some s) :
    (review check_d3d6930a6fa9_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d3d6930a6fa9_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d3d6930a6fa9_18 e k s h, applicable check_d3d6930a6fa9_18 e k s h⟩
example : probes check_d3d6930a6fa9_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第七条（节选）　公民应当维护公共场所秩序，遵守下列文明行为规范：（一）升国旗、唱国歌和祭奠英雄烈士时保持庄严肃穆；（二）遵循公共礼仪，衣着端庄得体，不大声喧哗，不大声播放音视频，不使用粗俗、低俗、侮辱性、歧视性的言语和肢体动作；（三）参观博物馆、纪念馆等场馆，服从场馆工作人员管理，遵守场馆秩序，观看电影、演出、比赛，文明喝彩助威和交流互动，离场时随身带走垃圾；（四）组织或者参加广场舞、露天表演、健身及其他文体娱乐活动时，合理选择时间、场地，依照规定使用音响设施、设备，控制外放音量，不妨碍他人；（五）等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右通行；（六）合理使用公共区域，不违规占用公共区域、公共设施，或者改变其用途；（七）其他维护公共场所秩序的文明行为规范。
逐项履行核对
-/
def check_f4bd6b296c9f_7 : Rule := ⟨.duty, "公民应当维护公共场所秩序，遵守下列文明行为规范：", ["升国旗、唱国歌和祭奠英雄烈士时保持庄严肃穆", "遵循公共礼仪，衣着端庄得体，不大声喧哗，不大声播放音视频，不使用粗俗、低俗、侮辱性、歧视性的言语和肢体动作", "参观博物馆、纪念馆等场馆，服从场馆工作人员管理，遵守场馆秩序，观看电影、演出、比赛，文明喝彩助威和交流互动，离场时随身带走垃圾", "组织或者参加广场舞、露天表演、健身及其他文体娱乐活动时，合理选择时间、场地，依照规定使用音响设施、设备，控制外放音量，不妨碍他人", "等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右通行", "合理使用公共区域，不违规占用公共区域、公共设施，或者改变其用途", "其他维护公共场所秩序的文明行为规范"]⟩
theorem rule_f4bd6b296c9f_7 (e : Evidence) (k : Nat) (s : String) (h : check_f4bd6b296c9f_7.items[k]? = some s) :
    (review check_f4bd6b296c9f_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4bd6b296c9f_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f4bd6b296c9f_7 e k s h, applicable check_f4bd6b296c9f_7 e k s h⟩
example : probes check_f4bd6b296c9f_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第九条（节选）　公民应当维护交通秩序，遵守下列文明行为规范：（一）文明驾驶机动车，不追逐竞驶、违规鸣笛、强行加塞、向车外抛物，通过人行横道主动礼让行人，临时停车和开车门、上下人员时避免妨碍其他车辆和行人；（二）文明营运公交车、出租车，不甩客、欺客和拒载，做到用语文明、服务规范；（三）文明乘坐公交车，不滋扰其他乘客、向车外抛物、强行占座，遵从引导、自觉排队、先下后上，主动为老弱病残孕乘客让座；（四）文明驾驶非机动车，不乱穿道路、逆行、扶身并行、双手离把或者手中持物、违规载人载物，规范佩戴头盔，注意避让行人和其他车辆；（五）文明通过道路，遵守交通信号指示，不乱穿道路、翻越护栏、停留嬉闹，不浏览手持电子设备，不推挤他人，不抢行；（六）按规定停放车辆，不占用盲道和消防通道；（七）其他维护交通秩序的文明行为规范。
逐项履行核对
-/
def check_f4bd6b296c9f_9 : Rule := ⟨.duty, "公民应当维护交通秩序，遵守下列文明行为规范：", ["文明驾驶机动车，不追逐竞驶、违规鸣笛、强行加塞、向车外抛物，通过人行横道主动礼让行人，临时停车和开车门、上下人员时避免妨碍其他车辆和行人", "文明营运公交车、出租车，不甩客、欺客和拒载，做到用语文明、服务规范", "文明乘坐公交车，不滋扰其他乘客、向车外抛物、强行占座，遵从引导、自觉排队、先下后上，主动为老弱病残孕乘客让座", "文明驾驶非机动车，不乱穿道路、逆行、扶身并行、双手离把或者手中持物、违规载人载物，规范佩戴头盔，注意避让行人和其他车辆", "文明通过道路，遵守交通信号指示，不乱穿道路、翻越护栏、停留嬉闹，不浏览手持电子设备，不推挤他人，不抢行", "按规定停放车辆，不占用盲道和消防通道", "其他维护交通秩序的文明行为规范"]⟩
theorem rule_f4bd6b296c9f_9 (e : Evidence) (k : Nat) (s : String) (h : check_f4bd6b296c9f_9.items[k]? = some s) :
    (review check_f4bd6b296c9f_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4bd6b296c9f_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f4bd6b296c9f_9 e k s h, applicable check_f4bd6b296c9f_9 e k s h⟩
example : probes check_f4bd6b296c9f_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十条（节选）　公民应当维护社区和谐，遵守下列文明行为规范：（一）不乱搭乱建建（构）筑物；（二）不在阳台外、窗外、屋顶、平台、外走廊和楼道等业主共有区域堆放、悬挂物品；（三）不从建（构）筑物内向外抛掷物品，防止建（构）筑物的附着物或者悬挂物、搁置物等掉落；（四）不违规饲养宠物，携犬只外出须拴牵引绳，及时清理犬只粪便；（五）不违规制造生活噪声，进行室内外装修装饰或者开展娱乐、体育锻炼等活动时，避免妨碍他人正常生活；（六）不乱停乱放车辆，不占用、堵塞车库出入口、安全出口、消防车通道；（七）不在建（构）筑物内的公共区域停放电动车或者为电动车充电；（八）不侵占、损毁公共设施，不在绿地上种菜，不私拉乱接水、电、气、通讯等线路；（九）不乱投放生活垃圾和装修垃圾，坚持源头减量，按照规定做好垃圾分类；（十）其他维护社区和谐的文明行为规范。
逐项履行核对
-/
def check_f4bd6b296c9f_10 : Rule := ⟨.duty, "公民应当维护社区和谐，遵守下列文明行为规范：", ["不乱搭乱建建（构）筑物", "不在阳台外、窗外、屋顶、平台、外走廊和楼道等业主共有区域堆放、悬挂物品", "不从建（构）筑物内向外抛掷物品，防止建（构）筑物的附着物或者悬挂物、搁置物等掉落", "不违规饲养宠物，携犬只外出须拴牵引绳，及时清理犬只粪便", "不违规制造生活噪声，进行室内外装修装饰或者开展娱乐、体育锻炼等活动时，避免妨碍他人正常生活", "不乱停乱放车辆，不占用、堵塞车库出入口、安全出口、消防车通道", "不在建（构）筑物内的公共区域停放电动车或者为电动车充电", "不侵占、损毁公共设施，不在绿地上种菜，不私拉乱接水、电、气、通讯等线路", "不乱投放生活垃圾和装修垃圾，坚持源头减量，按照规定做好垃圾分类", "其他维护社区和谐的文明行为规范"]⟩
theorem rule_f4bd6b296c9f_10 (e : Evidence) (k : Nat) (s : String) (h : check_f4bd6b296c9f_10.items[k]? = some s) :
    (review check_f4bd6b296c9f_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4bd6b296c9f_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f4bd6b296c9f_10 e k s h, applicable check_f4bd6b296c9f_10 e k s h⟩
example : probes check_f4bd6b296c9f_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十三条（节选）　公民、教育机构应当维护校园秩序，遵守下列文明行为规范：（一）教育机构坚持立德树人，培育优良校风、教风、学风，防止校园欺凌现象发生，保障学生生命安全和身心健康；（二）教育工作者加强师德修养，文明教学，尊重学生人格尊严，不体罚或者变相体罚学生；（三）学生遵规守纪，尊重师长，诚实守信，团结互助，自觉抵制校园欺凌及黄、赌、毒等违法行为，不沉迷网络，不浏览不良信息；（四）家长、监护人以及其他人员尊师重教，不侮辱、谩骂、威胁、殴打教育工作者，维护校园安宁；（五）其他维护校园秩序的文明行为规范。
逐项履行核对
-/
def check_f4bd6b296c9f_13 : Rule := ⟨.duty, "公民、教育机构应当维护校园秩序，遵守下列文明行为规范：", ["教育机构坚持立德树人，培育优良校风、教风、学风，防止校园欺凌现象发生，保障学生生命安全和身心健康", "教育工作者加强师德修养，文明教学，尊重学生人格尊严，不体罚或者变相体罚学生", "学生遵规守纪，尊重师长，诚实守信，团结互助，自觉抵制校园欺凌及黄、赌、毒等违法行为，不沉迷网络，不浏览不良信息", "家长、监护人以及其他人员尊师重教，不侮辱、谩骂、威胁、殴打教育工作者，维护校园安宁", "其他维护校园秩序的文明行为规范"]⟩
theorem rule_f4bd6b296c9f_13 (e : Evidence) (k : Nat) (s : String) (h : check_f4bd6b296c9f_13.items[k]? = some s) :
    (review check_f4bd6b296c9f_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4bd6b296c9f_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f4bd6b296c9f_13 e k s h, applicable check_f4bd6b296c9f_13 e k s h⟩
example : probes check_f4bd6b296c9f_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十四条（节选）　公民应当维护家庭和睦，遵守下列文明行为规范：（一）孝敬长辈，履行赡养义务，关心照料和探望问候老年人；（二）夫妻互相忠实、尊重、关爱、扶助；（三）履行抚养、教育义务，不纵容子女不良行为；（四）平等和睦相处，互相帮助，不实施家庭暴力，不虐待、遗弃家庭成员；（五）其他维护家庭和睦的文明行为规范。
逐项履行核对
-/
def check_f4bd6b296c9f_14 : Rule := ⟨.duty, "公民应当维护家庭和睦，遵守下列文明行为规范：", ["孝敬长辈，履行赡养义务，关心照料和探望问候老年人", "夫妻互相忠实、尊重、关爱、扶助", "履行抚养、教育义务，不纵容子女不良行为", "平等和睦相处，互相帮助，不实施家庭暴力，不虐待、遗弃家庭成员", "其他维护家庭和睦的文明行为规范"]⟩
theorem rule_f4bd6b296c9f_14 (e : Evidence) (k : Nat) (s : String) (h : check_f4bd6b296c9f_14.items[k]? = some s) :
    (review check_f4bd6b296c9f_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4bd6b296c9f_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f4bd6b296c9f_14 e k s h, applicable check_f4bd6b296c9f_14 e k s h⟩
example : probes check_f4bd6b296c9f_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第十六条（节选）　公民应当文明上网、文明用网，遵守下列文明行为规范：（一）遵纪守法，保守国家秘密、商业秘密，不侵犯他人隐私；（二）尊重自主创新，保护他人知识产权，不抄袭、剽窃他人作品，不下载和使用未经授权的网络产品；（三）传播先进文化，不发布、传播和观看具有迷信、色情、低俗、恐怖、暴力等内容的视听资料和信息；（四）抵制网络谣言，不编造、散布虚假信息或者其他未经证实的信息；（五）不参与网络赌博等违法活动；（六）文明互动，理性表达，不实施谩骂、侮辱、诽谤、恐吓、人肉搜索等网络暴力行为；（七）其他网络文明行为规范。
逐项履行核对
-/
def check_f4bd6b296c9f_16 : Rule := ⟨.duty, "公民应当文明上网、文明用网，遵守下列文明行为规范：", ["遵纪守法，保守国家秘密、商业秘密，不侵犯他人隐私", "尊重自主创新，保护他人知识产权，不抄袭、剽窃他人作品，不下载和使用未经授权的网络产品", "传播先进文化，不发布、传播和观看具有迷信、色情、低俗、恐怖、暴力等内容的视听资料和信息", "抵制网络谣言，不编造、散布虚假信息或者其他未经证实的信息", "不参与网络赌博等违法活动", "文明互动，理性表达，不实施谩骂、侮辱、诽谤、恐吓、人肉搜索等网络暴力行为", "其他网络文明行为规范"]⟩
theorem rule_f4bd6b296c9f_16 (e : Evidence) (k : Nat) (s : String) (h : check_f4bd6b296c9f_16.items[k]? = some s) :
    (review check_f4bd6b296c9f_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4bd6b296c9f_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f4bd6b296c9f_16 e k s h, applicable check_f4bd6b296c9f_16 e k s h⟩
example : probes check_f4bd6b296c9f_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
