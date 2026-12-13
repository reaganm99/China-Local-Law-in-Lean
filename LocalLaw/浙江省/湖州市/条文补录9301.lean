import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第三十六条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，可以通过下列方式发挥市人民代表大会代表的作用：（一）就地方性法规草案或者草案修改稿征求有关代表的意见；（二）按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见；（三）必要时，组织有关代表赴代表联络站听取人民群众的意见；（四）其他方式。
按项核对可选方式
-/
def check_1a654801c6bd_36 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，可以通过下列方式发挥市人民代表大会代表的作用：", .option, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求，邀请有关代表全程参与立法调研，听取代表意见", "必要时，组织有关代表赴代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_1a654801c6bd_36 (i : Nat) (e : Evidence) :
    review check_1a654801c6bd_36 i e = positive check_1a654801c6bd_36.mode ↔
    e.scope check_1a654801c6bd_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a654801c6bd_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a654801c6bd_36 i e
example : tests check_1a654801c6bd_36 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第九条（节选）　核心保护区按照以下标准划定：（一）太湖堤防工程的堤身和背水坡脚向陆域延伸十至三十米的护堤地；（二）有堤防溇港横塘的两岸之间水域、沙洲、滩地（包括可耕地）、行洪区以及堤身和背水坡脚向陆域延伸五至三十米的护堤地；（三）无堤防溇港横塘的两岸之间水域、沙洲、滩地（包括可耕地）、行洪区以及护岸迎水坡顶部向陆域延伸二至七米的区域。
按项核对办理规定
-/
def check_4757eb847b6e_9 : Rule :=
  ⟨"核心保护区按照以下标准划定：", .standard, ["太湖堤防工程的堤身和背水坡脚向陆域延伸十至三十米的护堤地", "有堤防溇港横塘的两岸之间水域、沙洲、滩地（包括可耕地）、行洪区以及堤身和背水坡脚向陆域延伸五至三十米的护堤地", "无堤防溇港横塘的两岸之间水域、沙洲、滩地（包括可耕地）、行洪区以及护岸迎水坡顶部向陆域延伸二至七米的区域"]⟩
theorem rule_4757eb847b6e_9 (i : Nat) (e : Evidence) :
    review check_4757eb847b6e_9 i e = positive check_4757eb847b6e_9.mode ↔
    e.scope check_4757eb847b6e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4757eb847b6e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4757eb847b6e_9 i e
example : tests check_4757eb847b6e_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第十八条（节选）　鼓励单位和个人依法开展下列传承和利用太湖溇港遗产的活动：（一）组织对见证太湖溇港历史的民俗活动、民间文学、传统音乐等非物质文化遗产的挖掘、整理和研究；（二）依托溇港横塘、溇港圩田、古村落等发展休闲观光农业、文旅产业、研学活动，推进溇港文化与其他地域特色文化融合发展；（三）培养相关非物质文化遗产传承人，组织遗产保护传承和活态展示展演，推进非物质文化遗产融入生活，培育新型文化业态；（四）组织出版丛书、志书、名人传，利用报刊、广播、影视、网络等多种形式进行宣传；（五）组织课题研究、交流合作；（六）其他有利于传承和利用太湖溇港遗产的活动。
按项核对政策支持
-/
def check_4757eb847b6e_18 : Rule :=
  ⟨"鼓励单位和个人依法开展下列传承和利用太湖溇港遗产的活动：", .support, ["组织对见证太湖溇港历史的民俗活动、民间文学、传统音乐等非物质文化遗产的挖掘、整理和研究", "依托溇港横塘、溇港圩田、古村落等发展休闲观光农业、文旅产业、研学活动，推进溇港文化与其他地域特色文化融合发展", "培养相关非物质文化遗产传承人，组织遗产保护传承和活态展示展演，推进非物质文化遗产融入生活，培育新型文化业态", "组织出版丛书、志书、名人传，利用报刊、广播、影视、网络等多种形式进行宣传", "组织课题研究、交流合作", "其他有利于传承和利用太湖溇港遗产的活动"]⟩
theorem rule_4757eb847b6e_18 (i : Nat) (e : Evidence) :
    review check_4757eb847b6e_18 i e = positive check_4757eb847b6e_18.mode ↔
    e.scope check_4757eb847b6e_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4757eb847b6e_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4757eb847b6e_18 i e
example : tests check_4757eb847b6e_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十条（节选）　全社会倡导下列行为：（一）爱护公共设施，节约公共资源；（二）遵守公共秩序，注重公共礼仪，言行举止得体，主动为老弱病残幼孕人士让座，保障无障碍通道通畅；（三）养成绿色生活习惯，自觉做好垃圾分类，减少噪声、粉尘、臭气等排放；（四）尊重不同地方、民族、群体的文明风俗习惯；（五）移风易俗，文明节庆、文明婚丧、文明祭扫，合理消费；（六）传承弘扬优秀历史文化，爱护名胜古迹，崇尚、学习、捍卫英雄烈士，保护英雄烈士纪念设施；（七）合理使用社区共有空间部位、设施设备，保持社区有序、整洁、美观；（八）诚实守信，爱岗敬业，热心服务，奉献社会；（九）尊老爱幼、家庭和睦、邻里团结；（十）其他有益于自然、社会、家庭和谐发展的行为。
按项核对政策支持
-/
def check_e82a6e792077_10 : Rule :=
  ⟨"全社会倡导下列行为：", .support, ["爱护公共设施，节约公共资源", "遵守公共秩序，注重公共礼仪，言行举止得体，主动为老弱病残幼孕人士让座，保障无障碍通道通畅", "养成绿色生活习惯，自觉做好垃圾分类，减少噪声、粉尘、臭气等排放", "尊重不同地方、民族、群体的文明风俗习惯", "移风易俗，文明节庆、文明婚丧、文明祭扫，合理消费", "传承弘扬优秀历史文化，爱护名胜古迹，崇尚、学习、捍卫英雄烈士，保护英雄烈士纪念设施", "合理使用社区共有空间部位、设施设备，保持社区有序、整洁、美观", "诚实守信，爱岗敬业，热心服务，奉献社会", "尊老爱幼、家庭和睦、邻里团结", "其他有益于自然、社会、家庭和谐发展的行为"]⟩
theorem rule_e82a6e792077_10 (i : Nat) (e : Evidence) :
    review check_e82a6e792077_10 i e = positive check_e82a6e792077_10.mode ↔
    e.scope check_e82a6e792077_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e82a6e792077_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e82a6e792077_10 i e
example : tests check_e82a6e792077_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第十八条（节选）　鼓励各类组织和个人依法开展下列湖笔文化保护和传承活动：（一）参与湖笔制作技艺传承人培养；（二）组织湖笔制作技艺的保护传承活动和活态展示展演；（三）编辑、出版湖笔作品图文集、湖笔制作专业书籍，创作反映湖笔历史文化的文学、艺术作品；（四）利用报刊、广播、影视、网络等多种形式开展湖笔文化宣传；（五）组织开展相关学术研究、交流；（六）其他有利于湖笔文化保护和传承的活动。
按项核对政策支持
-/
def check_c360b4b296aa_18 : Rule :=
  ⟨"鼓励各类组织和个人依法开展下列湖笔文化保护和传承活动：", .support, ["参与湖笔制作技艺传承人培养", "组织湖笔制作技艺的保护传承活动和活态展示展演", "编辑、出版湖笔作品图文集、湖笔制作专业书籍，创作反映湖笔历史文化的文学、艺术作品", "利用报刊、广播、影视、网络等多种形式开展湖笔文化宣传", "组织开展相关学术研究、交流", "其他有利于湖笔文化保护和传承的活动"]⟩
theorem rule_c360b4b296aa_18 (i : Nat) (e : Evidence) :
    review check_c360b4b296aa_18 i e = positive check_c360b4b296aa_18.mode ↔
    e.scope check_c360b4b296aa_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c360b4b296aa_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c360b4b296aa_18 i e
example : tests check_c360b4b296aa_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第四条（节选）　预防和化解矛盾纠纷工作应当纳入党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，并且遵循下列原则：（一）预防为主，注重源头治理；（二）遵守法律，保障公平公正；（三）调解优先，尊重当事人意愿；（四）主动服务，力求便民高效。
按项核对办理要求
-/
def check_eaa655a05615_4 : Rule :=
  ⟨"预防和化解矛盾纠纷工作应当纳入党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，并且遵循下列原则：", .duty, ["预防为主，注重源头治理", "遵守法律，保障公平公正", "调解优先，尊重当事人意愿", "主动服务，力求便民高效"]⟩
theorem rule_eaa655a05615_4 (i : Nat) (e : Evidence) :
    review check_eaa655a05615_4 i e = positive check_eaa655a05615_4.mode ↔
    e.scope check_eaa655a05615_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eaa655a05615_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eaa655a05615_4 i e
example : tests check_eaa655a05615_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
