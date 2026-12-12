import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文
第十六条　地方性法规草案有下列情形之一，可以由有关专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草：
（一）关系人民群众切身利益或者人民群众普遍关注的；
（二）经济社会发展急需的；
（三）综合性的或者涉及部门多的；
（四）其他需要由有关专门委员会或者常务委员会工作机构组织起草的。
专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草。委托机构负责委托起草工作的组织、管理、监督和评估。
由有关专门委员会或者常务委员会工作机构牵头起草地方性法规草案的，市人民政府有关部门应当参与配合。
列举情形之一 · 「地方性法规草案有下列情形之一，可以由有关专门委员会或者常务委员会工作机构牵头，组织相关部门、相关领域的专家等组成起草小组起草：」
-/
def check_9f0735402250_16 := review .alternative 4
theorem rule_9f0735402250_16 (xs : List Item) :
    check_9f0735402250_16 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9f0735402250_16 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9f0735402250_16 (List.replicate 4 .no) = .clear := by decide
example : check_9f0735402250_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_9f0735402250_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文
第十一条　城市建（构）筑物容貌应当符合下列要求：
（一）城市建（构）筑物不得违反城市容貌标准等规定搭建；
（二）城市建（构）筑物临街门窗、阳台、平台、屋顶、外走廊等区域不得堆放、吊挂有碍城市市容的物品，保持整洁、美观；
（三）城市建（构）筑物外立面不得擅自开设门窗、变更门窗形式或者位置；
（四）城市建（构）筑物设置油烟排放管道，应当保持外立面整洁、与建筑主体容貌相协调，不得违反民用建筑设计等规定设置；
（五）城市干道建（构）筑物临街外立面、顶部不得违反民用建筑设计等规定安装外置式防护栏（网）、遮阳（雨）蓬等设施；
（六）不得有法律法规规定的其他不符合城市容貌标准的行为。
分项义务 · 「城市建（构）筑物容貌应当符合下列要求：」
-/
def check_f6dbdcda5567_11 := review .obligation 6
theorem rule_f6dbdcda5567_11 (xs : List Item) :
    check_f6dbdcda5567_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f6dbdcda5567_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f6dbdcda5567_11 (List.replicate 6 .yes) = .clear := by decide
example : check_f6dbdcda5567_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_f6dbdcda5567_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第二十二条　管护主体应当按照树木正常生长的规律，定期对管护的树木组织修剪。有下列情形之一的，管护主体应当及时组织修剪树木，消除影响：
（一）因树木生长影响管线、交通安全的；
（二）因树木生长影响居民采光、通风和居住安全的；
（三）其他需要及时组织修剪的。
其他任何单位和个人不得擅自修剪城市绿地上的树木。
列举情形之一 · 「有下列情形之一的，管护主体应当及时组织修剪树木，消除影响：」
-/
def check_7d6264079e64_22 := review .alternative 3
theorem rule_7d6264079e64_22 (xs : List Item) :
    check_7d6264079e64_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_7d6264079e64_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_7d6264079e64_22 (List.replicate 3 .no) = .clear := by decide
example : check_7d6264079e64_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_7d6264079e64_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文
第二十一条　安宁河流域禁止下列行为：
（一）在河道管理范围内修建围堤、阻水渠道、阻水道路；建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；种植高杆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；设置拦河渔具；堆放、倾倒、掩埋、弃置、处理固体废物、畜禽污染物或者其他污染物；
（二）在堤防和护堤地，建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（三）向水体排放油类、酸液、碱液、剧毒废液或者排放、倾倒工业废渣、垃圾等废弃物；
（四）向河道内丢弃农药、农药包装物、秸秆、农膜等农业废弃物；
（五）在河道内清洗装贮过油类或者有毒污染物的车辆、容器、包装物；
（六）使用禁用的农药；
（七）在养殖业中使用禁用的药品和其他化合物，或者将人用药品用于动物；
（八）法律、法规禁止的其他行为。
分项禁止 · 「安宁河流域禁止下列行为：」
-/
def check_bfeb50896226_21 := review .prohibition 8
theorem rule_bfeb50896226_21 (xs : List Item) :
    check_bfeb50896226_21 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_bfeb50896226_21 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_bfeb50896226_21 (List.replicate 8 .no) = .clear := by decide
example : check_bfeb50896226_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_bfeb50896226_21 (List.replicate 7 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
