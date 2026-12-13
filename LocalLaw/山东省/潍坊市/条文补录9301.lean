import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第十条（节选）　服务对象可以通过12345热线提出以下非紧急类事项：（一）对政务信息、公共服务信息等方面的咨询；（二）依法应当由国家机关和承担公共服务职能的企业、事业单位解决的诉求；（三）对经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的意见建议；（四）对国家机关和承担公共服务职能的企业、事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉、举报。
按项核对可选方式
-/
def check_fd39b590c43e_10 : Rule :=
  ⟨"服务对象可以通过12345热线提出以下非紧急类事项：", .option, ["对政务信息、公共服务信息等方面的咨询", "依法应当由国家机关和承担公共服务职能的企业、事业单位解决的诉求", "对经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的意见建议", "对国家机关和承担公共服务职能的企业、事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉、举报"]⟩
theorem rule_fd39b590c43e_10 (i : Nat) (e : Evidence) :
    review check_fd39b590c43e_10 i e = positive check_fd39b590c43e_10.mode ↔
    e.scope check_fd39b590c43e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd39b590c43e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd39b590c43e_10 i e
example : tests check_fd39b590c43e_10 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十七条（节选）　因供热企业原因导致室内温度不达标的，供热企业应当采取措施，保证供热温度达到规定标准，并按照下列标准向用户退还热费：（一）卧室、起居室温度低于十八摄氏度、高于十六摄氏度（含）的，退还温度不达标天数热费的百分之五十；（二）卧室、起居室温度低于十六摄氏度的，退还温度不达标天数的全额热费。
按项核对办理要求
-/
def check_b895a1a5951d_37 : Rule :=
  ⟨"因供热企业原因导致室内温度不达标的，供热企业应当采取措施，保证供热温度达到规定标准，并按照下列标准向用户退还热费：", .duty, ["卧室、起居室温度低于十八摄氏度、高于十六摄氏度（含）的，退还温度不达标天数热费的百分之五十", "卧室、起居室温度低于十六摄氏度的，退还温度不达标天数的全额热费"]⟩
theorem rule_b895a1a5951d_37 (i : Nat) (e : Evidence) :
    review check_b895a1a5951d_37 i e = positive check_b895a1a5951d_37.mode ↔
    e.scope check_b895a1a5951d_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b895a1a5951d_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b895a1a5951d_37 i e
example : tests check_b895a1a5951d_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第八条（节选）　规定下列事项的地方性法规，应当由市人民代表大会通过：（一）本市特别重大的事项；（二）市人民代表大会及其常务委员会制定地方性法规的程序；（三）对市人民代表大会的法定职责和议事程序作出的具体规定；（四）应当由市人民代表大会制定地方性法规的其他事项。
按项核对办理要求
-/
def check_644c50a64345_8 : Rule :=
  ⟨"规定下列事项的地方性法规，应当由市人民代表大会通过：", .duty, ["本市特别重大的事项", "市人民代表大会及其常务委员会制定地方性法规的程序", "对市人民代表大会的法定职责和议事程序作出的具体规定", "应当由市人民代表大会制定地方性法规的其他事项"]⟩
theorem rule_644c50a64345_8 (i : Nat) (e : Evidence) :
    review check_644c50a64345_8 i e = positive check_644c50a64345_8.mode ↔
    e.scope check_644c50a64345_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_644c50a64345_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_644c50a64345_8 i e
example : tests check_644c50a64345_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十七条（节选）　历史建筑、传统风貌建筑保护范围内因公共利益需要进行建设活动，按照下列情形处理：（一）对历史建筑无法实施原址保护、必须迁移异地保护或者拆除的，按照有关法律法规的规定办理相关手续；（二）对传统风貌建筑翻建、改建或者拆除的，应当符合其所在的历史文化街区、历史文化名镇、名村保护规划或者历史地段保护规划的要求。
按项核对办理规定
-/
def check_25ca18dd5896_27 : Rule :=
  ⟨"历史建筑、传统风貌建筑保护范围内因公共利益需要进行建设活动，按照下列情形处理：", .standard, ["对历史建筑无法实施原址保护、必须迁移异地保护或者拆除的，按照有关法律法规的规定办理相关手续", "对传统风貌建筑翻建、改建或者拆除的，应当符合其所在的历史文化街区、历史文化名镇、名村保护规划或者历史地段保护规划的要求"]⟩
theorem rule_25ca18dd5896_27 (i : Nat) (e : Evidence) :
    review check_25ca18dd5896_27 i e = positive check_25ca18dd5896_27.mode ↔
    e.scope check_25ca18dd5896_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25ca18dd5896_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25ca18dd5896_27 i e
example : tests check_25ca18dd5896_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十四条（节选）　下列事项在报请批准前，应当经市、县（市）国土空间规划委员会审议：（一）编制或者修改城市绿地系统规划；（二）划定或者调整城市绿线；（三）改变城市绿地性质；（四）绿地面积达不到规定标准而确需建设的建设项目；（五）重要的城市绿化工程设计方案；（六）涉及城市绿化的其他重大事项。
按项核对办理要求
-/
def check_4dd4e4997210_14 : Rule :=
  ⟨"下列事项在报请批准前，应当经市、县（市）国土空间规划委员会审议：", .duty, ["编制或者修改城市绿地系统规划", "划定或者调整城市绿线", "改变城市绿地性质", "绿地面积达不到规定标准而确需建设的建设项目", "重要的城市绿化工程设计方案", "涉及城市绿化的其他重大事项"]⟩
theorem rule_4dd4e4997210_14 (i : Nat) (e : Evidence) :
    review check_4dd4e4997210_14 i e = positive check_4dd4e4997210_14.mode ↔
    e.scope check_4dd4e4997210_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4dd4e4997210_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4dd4e4997210_14 i e
example : tests check_4dd4e4997210_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十七条（节选）　在海岸带范围内，下列区域应当划定为限制开发区域：（一）传统渔场，重要海水养殖区；（二）重要天然卤水资源矿藏区；（三）未列入严格保护区域的自然岸线所在的海岸带区域；（四）其他自然形态保持基本完好、生态功能和资源价值较好、开发利用程度较低的区域。
按项核对办理要求
-/
def check_52b38420a9d9_17 : Rule :=
  ⟨"在海岸带范围内，下列区域应当划定为限制开发区域：", .duty, ["传统渔场，重要海水养殖区", "重要天然卤水资源矿藏区", "未列入严格保护区域的自然岸线所在的海岸带区域", "其他自然形态保持基本完好、生态功能和资源价值较好、开发利用程度较低的区域"]⟩
theorem rule_52b38420a9d9_17 (i : Nat) (e : Evidence) :
    review check_52b38420a9d9_17 i e = positive check_52b38420a9d9_17.mode ↔
    e.scope check_52b38420a9d9_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52b38420a9d9_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52b38420a9d9_17 i e
example : tests check_52b38420a9d9_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第七条（节选）　居民委员会在街道办事处、镇人民政府指导下开展下列工作：（一）指导、监督业主大会、业主委员会依法开展业主自治工作；（二）指导、监督物业服务人依法履行义务，调解物业纠纷；（三）组织实施旧住宅区业主大会成立前的物业管理工作；（四）履行网格化管理职责，及时排查、化解物业管理纠纷；（五）与物业管理相关的其他职责。
按项核对列明工作
-/
def check_979647aa11db_7 : Rule :=
  ⟨"居民委员会在街道办事处、镇人民政府指导下开展下列工作：", .task, ["指导、监督业主大会、业主委员会依法开展业主自治工作", "指导、监督物业服务人依法履行义务，调解物业纠纷", "组织实施旧住宅区业主大会成立前的物业管理工作", "履行网格化管理职责，及时排查、化解物业管理纠纷", "与物业管理相关的其他职责"]⟩
theorem rule_979647aa11db_7 (i : Nat) (e : Evidence) :
    review check_979647aa11db_7 i e = positive check_979647aa11db_7.mode ↔
    e.scope check_979647aa11db_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_979647aa11db_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_979647aa11db_7 i e
example : tests check_979647aa11db_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第三十条（节选）　鼓励在青州古城内依法从事下列活动：（一）研究、保护、传承非物质文化遗产；（二）开办博物馆、美术馆、展览馆、图书馆；（三）经营民宿、特色餐馆等，发展旅游服务业；（四）组织戏曲文学、民间艺术创作和表演，开展民俗活动；（五）开发、制作、展示、销售旅游纪念品、传统特色产品、民间工艺品；（六）发展文化创意产业，开展影视剧、动漫和摄影等创作；（七）其他有利于青州古城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_b4d17d614b45_30 : Rule :=
  ⟨"鼓励在青州古城内依法从事下列活动：", .support, ["研究、保护、传承非物质文化遗产", "开办博物馆、美术馆、展览馆、图书馆", "经营民宿、特色餐馆等，发展旅游服务业", "组织戏曲文学、民间艺术创作和表演，开展民俗活动", "开发、制作、展示、销售旅游纪念品、传统特色产品、民间工艺品", "发展文化创意产业，开展影视剧、动漫和摄影等创作", "其他有利于青州古城保护和历史文化传承、传播的活动"]⟩
theorem rule_b4d17d614b45_30 (i : Nat) (e : Evidence) :
    review check_b4d17d614b45_30 i e = positive check_b4d17d614b45_30.mode ↔
    e.scope check_b4d17d614b45_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4d17d614b45_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4d17d614b45_30 i e
example : tests check_b4d17d614b45_30 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
