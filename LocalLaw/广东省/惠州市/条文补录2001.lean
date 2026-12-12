import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第十四条（节选）　历史文化名城保护规划应当明确下列重点保护内容：（一）东江、西枝江、西湖自然水系与历史城区相融共依的城址环境和山水格局，历史城区的空间特色结构；（二）与罗浮山宗教文化相互依存的自然和人文景观；（三）惠州西湖风景名胜区的风貌格局、山水界面和主要景观视线通廊；（四）北门直街、金带街、水东街、铁炉湖及淡水老城等历史文化街区的空间格局和历史风貌；（五）叶挺故居、百庆楼、罗氏祖祠、归善学宫、东坡井、宾兴馆、惠州府城遗址、平海城门楼等文物保护单位和地下文物埋藏区；（六）演达小学、鼎臣亭、惠州生产资料商店、淡水战时钟楼、三太子庙等历史建筑；（七）惠东渔歌、罗浮山百草油制作技艺、小金口麒麟舞、淡水客家凉帽制作技艺、舞火狗、龙门农民画、惠州莫家拳等非物质文化遗产；（八）市人民政府确定的其他重点保护内容。
清单义务适用
-/
def check_635bac02ae35_14 : Rule := ⟨.duty, "历史文化名城保护规划应当明确下列重点保护内容：", ["东江、西枝江、西湖自然水系与历史城区相融共依的城址环境和山水格局，历史城区的空间特色结构", "与罗浮山宗教文化相互依存的自然和人文景观", "惠州西湖风景名胜区的风貌格局、山水界面和主要景观视线通廊", "北门直街、金带街、水东街、铁炉湖及淡水老城等历史文化街区的空间格局和历史风貌", "叶挺故居、百庆楼、罗氏祖祠、归善学宫、东坡井、宾兴馆、惠州府城遗址、平海城门楼等文物保护单位和地下文物埋藏区", "演达小学、鼎臣亭、惠州生产资料商店、淡水战时钟楼、三太子庙等历史建筑", "惠东渔歌、罗浮山百草油制作技艺、小金口麒麟舞、淡水客家凉帽制作技艺、舞火狗、龙门农民画、惠州莫家拳等非物质文化遗产", "市人民政府确定的其他重点保护内容"]⟩
theorem rule_635bac02ae35_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_635bac02ae35_14.items[k]? = some s) (a : eligible e s) :
    review check_635bac02ae35_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_635bac02ae35_14 e k s h a
example : tests check_635bac02ae35_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第六条（节选）　城镇道路、管线敷设以及水利工程施工除符合本条例第五条的规定外，还应当符合下列扬尘污染防治要求：（一）实施路面切割、破碎等作业时，在作业表面采取洒水、喷雾等措施；（二）以分段开挖、分段回填方式施工的，对已回填的沟槽采取覆盖、洒水等措施；（三）使用风钻挖掘地面和清扫施工现场时，采取洒水、喷雾等措施；（四）路面开挖后未能及时回填、硬化的，采取遮盖等措施。
清单义务适用
-/
def check_48f6f62d7d98_6 : Rule := ⟨.duty, "城镇道路、管线敷设以及水利工程施工除符合本条例第五条的规定外，还应当符合下列扬尘污染防治要求：", ["实施路面切割、破碎等作业时，在作业表面采取洒水、喷雾等措施", "以分段开挖、分段回填方式施工的，对已回填的沟槽采取覆盖、洒水等措施", "使用风钻挖掘地面和清扫施工现场时，采取洒水、喷雾等措施", "路面开挖后未能及时回填、硬化的，采取遮盖等措施"]⟩
theorem rule_48f6f62d7d98_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_48f6f62d7d98_6.items[k]? = some s) (a : eligible e s) :
    review check_48f6f62d7d98_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_48f6f62d7d98_6 e k s h a
example : tests check_48f6f62d7d98_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第十二条（节选）　从事水泥、砂石、预拌混凝土及预拌砂浆生产经营、矿产开采等易产生扬尘污染的企业应当符合下列扬尘污染防治要求：（一）厂区主要道路以及出入口地面应当进行铺装或者硬化处理，并辅以洒水等措施；（二）厂区车辆出入口配备车辆冲洗设备和沉淀过滤设施，车辆出场时将车轮、车身清洗干净；（三）物料以密闭方式运出厂区，防止因遗撒造成扬尘污染。
清单义务适用
-/
def check_48f6f62d7d98_12 : Rule := ⟨.duty, "从事水泥、砂石、预拌混凝土及预拌砂浆生产经营、矿产开采等易产生扬尘污染的企业应当符合下列扬尘污染防治要求：", ["厂区主要道路以及出入口地面应当进行铺装或者硬化处理，并辅以洒水等措施", "厂区车辆出入口配备车辆冲洗设备和沉淀过滤设施，车辆出场时将车轮、车身清洗干净", "物料以密闭方式运出厂区，防止因遗撒造成扬尘污染"]⟩
theorem rule_48f6f62d7d98_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_48f6f62d7d98_12.items[k]? = some s) (a : eligible e s) :
    review check_48f6f62d7d98_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_48f6f62d7d98_12 e k s h a
example : tests check_48f6f62d7d98_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
