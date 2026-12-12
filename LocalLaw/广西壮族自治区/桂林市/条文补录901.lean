import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十条（节选）　市、县级人民政府可以在喀斯特景观资源集中区设立喀斯特景观资源保护区或者喀斯特自然公园。
主体许可行为
-/
def check_1b515a7a18f3_10 : Rule := ⟨.may, none, some "市、县级人民政府", "在喀斯特景观资源集中区设立喀斯特景观资源保护区或者喀斯特自然公园"⟩
theorem rule_1b515a7a18f3_10 (x : Request) :
    basis check_1b515a7a18f3_10 x = .allowed ↔ established check_1b515a7a18f3_10 x :=
  basis_iff check_1b515a7a18f3_10 x
example : tests check_1b515a7a18f3_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十七条（节选）　常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究予以答复。
主体许可行为
-/
def check_fdd75db03942_57 : Rule := ⟨.may, none, some "常务委员会法制工作委员会", "对地方性法规有关具体问题的询问进行研究予以答复"⟩
theorem rule_fdd75db03942_57 (x : Request) :
    basis check_fdd75db03942_57 x = .allowed ↔ established check_fdd75db03942_57 x :=
  basis_iff check_fdd75db03942_57 x
example : tests check_fdd75db03942_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十四条（节选）　有关的专门委员会、常务委员会法制工作委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_fdd75db03942_64 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会法制工作委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_fdd75db03942_64 (x : Request) :
    basis check_fdd75db03942_64 x = .allowed ↔ established check_fdd75db03942_64 x :=
  basis_iff check_fdd75db03942_64 x
example : tests check_fdd75db03942_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第二十三条（节选）　任何组织和个人有权对政务服务工作中的违法违规行为进行投诉和举报。
主体权利行使
-/
def check_52a04dfa5f88_23 : Rule := ⟨.right, none, some "任何组织和个人", "对政务服务工作中的违法违规行为进行投诉和举报"⟩
theorem rule_52a04dfa5f88_23 (x : Request) :
    basis check_52a04dfa5f88_23 x = .entitled ↔ established check_52a04dfa5f88_23 x :=
  basis_iff check_52a04dfa5f88_23 x
example : tests check_52a04dfa5f88_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175d0ad846306e1
原文节选
第十五条（节选）　生态环境主管部门可以采用现场检查、电子监控、自动监测、遥感监测、远红外摄像等方式对在用机动车大气污染物排放状况进行监督抽测。
主体许可行为
-/
def check_8c644459e7ab_15 : Rule := ⟨.may, none, some "生态环境主管部门", "采用现场检查、电子监控、自动监测、遥感监测、远红外摄像等方式对在用机动车大气污染物排放状况进行监督抽测"⟩
theorem rule_8c644459e7ab_15 (x : Request) :
    basis check_8c644459e7ab_15 x = .allowed ↔ established check_8c644459e7ab_15 x :=
  basis_iff check_8c644459e7ab_15 x
example : tests check_8c644459e7ab_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市桂林米粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1612263900146
原文节选
第十八条（节选）　使用传统技艺制作桂林米粉的，可以在经营场所或者产品包装上进行标识。
条件许可行为
-/
def check_5b2b4ccb410b_18 : Rule := ⟨.may, some "使用传统技艺制作桂林米粉的", none, "在经营场所或者产品包装上进行标识"⟩
theorem rule_5b2b4ccb410b_18 (x : Request) :
    basis check_5b2b4ccb410b_18 x = .allowed ↔ established check_5b2b4ccb410b_18 x :=
  basis_iff check_5b2b4ccb410b_18 x
example : tests check_5b2b4ccb410b_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第六条（节选）　石刻所在地的村民委员会可以建立群众性保护组织对石刻进行保护。
主体许可行为
-/
def check_3054a57c1cae_6 : Rule := ⟨.may, none, some "石刻所在地的村民委员会", "建立群众性保护组织对石刻进行保护"⟩
theorem rule_3054a57c1cae_6 (x : Request) :
    basis check_3054a57c1cae_6 x = .allowed ↔ established check_3054a57c1cae_6 x :=
  basis_iff check_3054a57c1cae_6 x
example : tests check_3054a57c1cae_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十二条（节选）　市、县级人民政府文物行政主管部门可以将石刻档案资料交送公共图书馆保存。
主体许可行为
-/
def check_3054a57c1cae_22 : Rule := ⟨.may, none, some "市、县级人民政府文物行政主管部门", "将石刻档案资料交送公共图书馆保存"⟩
theorem rule_3054a57c1cae_22 (x : Request) :
    basis check_3054a57c1cae_22 x = .allowed ↔ established check_3054a57c1cae_22 x :=
  basis_iff check_3054a57c1cae_22 x
example : tests check_3054a57c1cae_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第二十四条（节选）　因石刻病害、自然灾害或者其他原因造成单件石刻的文字符号、图形图像、造型造像全部消失或者单件石刻完全损毁的，文物行政主管部门可以核减石刻登记数量。
条件许可行为
-/
def check_3054a57c1cae_24 : Rule := ⟨.may, some "因石刻病害、自然灾害或者其他原因造成单件石刻的文字符号、图形图像、造型造像全部消失或者单件石刻完全损毁的", some "文物行政主管部门", "核减石刻登记数量"⟩
theorem rule_3054a57c1cae_24 (x : Request) :
    basis check_3054a57c1cae_24 x = .allowed ↔ established check_3054a57c1cae_24 x :=
  basis_iff check_3054a57c1cae_24 x
example : tests check_3054a57c1cae_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十二条（节选）　市、县级红军长征湘江战役文化保护传承机构可以对档案、文物以外的其他文献、手稿、视听资料和实物等红色资源实行保护管理。
主体许可行为
-/
def check_dc4a1faa0598_12 : Rule := ⟨.may, none, some "市、县级红军长征湘江战役文化保护传承机构", "对档案、文物以外的其他文献、手稿、视听资料和实物等红色资源实行保护管理"⟩
theorem rule_dc4a1faa0598_12 (x : Request) :
    basis check_dc4a1faa0598_12 x = .allowed ↔ established check_dc4a1faa0598_12 x :=
  basis_iff check_dc4a1faa0598_12 x
example : tests check_dc4a1faa0598_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
