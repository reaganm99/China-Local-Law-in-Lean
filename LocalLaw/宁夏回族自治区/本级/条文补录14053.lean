import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十七条（节选）　价格主管部门应当履行下列价格服务职责：（一）完善价格新闻发布机制，加强价格法律、法规和政策的宣传；（二）公布定价目录、定价听证目录、成本监审目录等价格管理依据，公示政府制定价格的项目、标准等信息；
列举前两项分别核对
-/
def check_3496d91579d0_27 : Rule :=
  ⟨"价格主管部门应当履行下列价格服务职责", .must, "完善价格新闻发布机制，加强价格法律、法规和政策的宣传", "公布定价目录、定价听证目录、成本监审目录等价格管理依据，公示政府制定价格的项目、标准等信息"⟩
theorem rule_3496d91579d0_27 (e : Evidence) (i : Position) :
    review check_3496d91579d0_27 e i = .fulfilled ↔
    e.applies check_3496d91579d0_27 i (words check_3496d91579d0_27 i) = .yes ∧
    e.fact check_3496d91579d0_27 i (words check_3496d91579d0_27 i) = .yes :=
  positive_iff check_3496d91579d0_27 e i
example : tests check_3496d91579d0_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十条（节选）　职工代表履行下列义务：（一）遵守企业的规章制度，提高参与民主管理能力；（二）应当征求选区职工的意见，并按照多数职工的意见在职工代表大会上如实反映职工的意见和要求；
列举前两项归类核对
-/
def check_aa984d44aca1_10 : Rule :=
  ⟨"职工代表履行下列义务", .member, "遵守企业的规章制度，提高参与民主管理能力", "应当征求选区职工的意见，并按照多数职工的意见在职工代表大会上如实反映职工的意见和要求"⟩
theorem rule_aa984d44aca1_10 (e : Evidence) (i : Position) :
    review check_aa984d44aca1_10 e i = .listed ↔
    e.applies check_aa984d44aca1_10 i (words check_aa984d44aca1_10 i) = .yes ∧
    e.fact check_aa984d44aca1_10 i (words check_aa984d44aca1_10 i) = .yes :=
  positive_iff check_aa984d44aca1_10 e i
example : tests check_aa984d44aca1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十六条（节选）　司法鉴定机构应当履行下列职责：（一）依法接受司法鉴定委托，按照登记的业务范围指派符合条件的司法鉴定人实施司法鉴定；（二）为司法鉴定人执业活动提供必要的条件和物质保障；
列举前两项分别核对
-/
def check_9325cd749710_16 : Rule :=
  ⟨"司法鉴定机构应当履行下列职责", .must, "依法接受司法鉴定委托，按照登记的业务范围指派符合条件的司法鉴定人实施司法鉴定", "为司法鉴定人执业活动提供必要的条件和物质保障"⟩
theorem rule_9325cd749710_16 (e : Evidence) (i : Position) :
    review check_9325cd749710_16 e i = .fulfilled ↔
    e.applies check_9325cd749710_16 i (words check_9325cd749710_16 i) = .yes ∧
    e.fact check_9325cd749710_16 i (words check_9325cd749710_16 i) = .yes :=
  positive_iff check_9325cd749710_16 e i
example : tests check_9325cd749710_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第十八条（节选）　司法鉴定人应当在一个司法鉴定机构执业，并履行下列义务：（一）按照其登记的执业类别从事司法鉴定业务；（二）受所在司法鉴定机构指派，按照规定或者约定的时限完成司法鉴定工作，出具司法鉴定意见，对鉴定意见负责；
列举前两项归类核对
-/
def check_9325cd749710_18 : Rule :=
  ⟨"司法鉴定人应当在一个司法鉴定机构执业，并履行下列义务", .member, "按照其登记的执业类别从事司法鉴定业务", "受所在司法鉴定机构指派，按照规定或者约定的时限完成司法鉴定工作，出具司法鉴定意见，对鉴定意见负责"⟩
theorem rule_9325cd749710_18 (e : Evidence) (i : Position) :
    review check_9325cd749710_18 e i = .listed ↔
    e.applies check_9325cd749710_18 i (words check_9325cd749710_18 i) = .yes ∧
    e.fact check_9325cd749710_18 i (words check_9325cd749710_18 i) = .yes :=
  positive_iff check_9325cd749710_18 e i
example : tests check_9325cd749710_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十八条（节选）　储备粮原粮承储主体应当具备以下条件：（一）仓库容量达到自治区规定的规模，仓库条件符合国家有关粮食储存标准和技术规范的要求；（二）具有与粮食储存功能、仓型、进出粮方式、粮食品种、储粮周期等相适应的仓储设备；
列举前两项分别核对
-/
def check_1fdda9137c3d_18 : Rule :=
  ⟨"储备粮原粮承储主体应当具备以下条件", .must, "仓库容量达到自治区规定的规模，仓库条件符合国家有关粮食储存标准和技术规范的要求", "具有与粮食储存功能、仓型、进出粮方式、粮食品种、储粮周期等相适应的仓储设备"⟩
theorem rule_1fdda9137c3d_18 (e : Evidence) (i : Position) :
    review check_1fdda9137c3d_18 e i = .fulfilled ↔
    e.applies check_1fdda9137c3d_18 i (words check_1fdda9137c3d_18 i) = .yes ∧
    e.fact check_1fdda9137c3d_18 i (words check_1fdda9137c3d_18 i) = .yes :=
  positive_iff check_1fdda9137c3d_18 e i
example : tests check_1fdda9137c3d_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十九条（节选）　成品粮和食用植物油承储主体应当具备下列条件：（一）依法进行登记注册；（二）具备相应资金筹措能力；
列举前两项分别核对
-/
def check_1fdda9137c3d_19 : Rule :=
  ⟨"成品粮和食用植物油承储主体应当具备下列条件", .must, "依法进行登记注册", "具备相应资金筹措能力"⟩
theorem rule_1fdda9137c3d_19 (e : Evidence) (i : Position) :
    review check_1fdda9137c3d_19 e i = .fulfilled ↔
    e.applies check_1fdda9137c3d_19 i (words check_1fdda9137c3d_19 i) = .yes ∧
    e.fact check_1fdda9137c3d_19 i (words check_1fdda9137c3d_19 i) = .yes :=
  positive_iff check_1fdda9137c3d_19 e i
example : tests check_1fdda9137c3d_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十七条（节选）　县级人民政府应当履行下列宗教事务管理职责：（一）做好本行政区域内宗教工作的统筹规划、协调指导和督促检查；（二）开展党的宗教工作理论和方针政策宣传教育；
列举前两项分别核对
-/
def check_cb084507879e_67 : Rule :=
  ⟨"县级人民政府应当履行下列宗教事务管理职责", .must, "做好本行政区域内宗教工作的统筹规划、协调指导和督促检查", "开展党的宗教工作理论和方针政策宣传教育"⟩
theorem rule_cb084507879e_67 (e : Evidence) (i : Position) :
    review check_cb084507879e_67 e i = .fulfilled ↔
    e.applies check_cb084507879e_67 i (words check_cb084507879e_67 i) = .yes ∧
    e.fact check_cb084507879e_67 i (words check_cb084507879e_67 i) = .yes :=
  positive_iff check_cb084507879e_67 e i
example : tests check_cb084507879e_67 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十九条（节选）　村（居）民委员会应当协助乡（镇）人民政府和街道办事处履行下列职责：（一）宣传贯彻党的宗教工作理论和方针政策以及法律、法规、规章；（二）督促宗教活动场所健全民主管理制度，指导宗教活动场所开展管理组织换届和主要教职民主选聘、财务收支公开等工作；
列举前两项分别核对
-/
def check_cb084507879e_69 : Rule :=
  ⟨"村（居）民委员会应当协助乡（镇）人民政府和街道办事处履行下列职责", .must, "宣传贯彻党的宗教工作理论和方针政策以及法律、法规、规章", "督促宗教活动场所健全民主管理制度，指导宗教活动场所开展管理组织换届和主要教职民主选聘、财务收支公开等工作"⟩
theorem rule_cb084507879e_69 (e : Evidence) (i : Position) :
    review check_cb084507879e_69 e i = .fulfilled ↔
    e.applies check_cb084507879e_69 i (words check_cb084507879e_69 i) = .yes ∧
    e.fact check_cb084507879e_69 i (words check_cb084507879e_69 i) = .yes :=
  positive_iff check_cb084507879e_69 e i
example : tests check_cb084507879e_69 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第十六条（节选）　村民代表的主要职责：（一）参加村民代表会议，讨论决定村民会议授权的事项；（二）与推选户或者本村民小组村民联系，征求并反映村民的意见和建议；
列举前两项归类核对
-/
def check_9726ff218fbc_16 : Rule :=
  ⟨"村民代表的主要职责", .member, "参加村民代表会议，讨论决定村民会议授权的事项", "与推选户或者本村民小组村民联系，征求并反映村民的意见和建议"⟩
theorem rule_9726ff218fbc_16 (e : Evidence) (i : Position) :
    review check_9726ff218fbc_16 e i = .listed ↔
    e.applies check_9726ff218fbc_16 i (words check_9726ff218fbc_16 i) = .yes ∧
    e.fact check_9726ff218fbc_16 i (words check_9726ff218fbc_16 i) = .yes :=
  positive_iff check_9726ff218fbc_16 e i
example : tests check_9726ff218fbc_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第六条（节选）　开发区管理机构作为所属县级以上人民政府的派出机构，对开发区经济事务实行管理，履行下列职责：（一）执行法律、法规、规章，制定和实施开发区各项管理制度；（二）编制、修改、实施开发区产业规划、专项规划；
列举前两项归类核对
-/
def check_85dc92405fb4_6 : Rule :=
  ⟨"开发区管理机构作为所属县级以上人民政府的派出机构，对开发区经济事务实行管理，履行下列职责", .member, "执行法律、法规、规章，制定和实施开发区各项管理制度", "编制、修改、实施开发区产业规划、专项规划"⟩
theorem rule_85dc92405fb4_6 (e : Evidence) (i : Position) :
    review check_85dc92405fb4_6 e i = .listed ↔
    e.applies check_85dc92405fb4_6 i (words check_85dc92405fb4_6 i) = .yes ∧
    e.fact check_85dc92405fb4_6 i (words check_85dc92405fb4_6 i) = .yes :=
  positive_iff check_85dc92405fb4_6 e i
example : tests check_85dc92405fb4_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十八条（节选）　县级以上人民政府应当采取下列措施减少污染物排放：（一）优化产业结构、布局，合理利用资源，发展循环经济；（二）严格限制高耗能、高污染、产能过剩行业的发展；
列举前两项分别核对
-/
def check_bed5e5192b3f_18 : Rule :=
  ⟨"县级以上人民政府应当采取下列措施减少污染物排放", .must, "优化产业结构、布局，合理利用资源，发展循环经济", "严格限制高耗能、高污染、产能过剩行业的发展"⟩
theorem rule_bed5e5192b3f_18 (e : Evidence) (i : Position) :
    review check_bed5e5192b3f_18 e i = .fulfilled ↔
    e.applies check_bed5e5192b3f_18 i (words check_bed5e5192b3f_18 i) = .yes ∧
    e.fact check_bed5e5192b3f_18 i (words check_bed5e5192b3f_18 i) = .yes :=
  positive_iff check_bed5e5192b3f_18 e i
example : tests check_bed5e5192b3f_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十条（节选）　企业事业单位和其他生产经营者应当采取下列措施减少污染物排放：（一）研究、开发新生产工艺、技术，淘汰落后的生产工艺、技术和设施；（二）优先使用清洁能源，采用资源利用率高、污染物排放量少的工艺、设备；
列举前两项分别核对
-/
def check_bed5e5192b3f_20 : Rule :=
  ⟨"企业事业单位和其他生产经营者应当采取下列措施减少污染物排放", .must, "研究、开发新生产工艺、技术，淘汰落后的生产工艺、技术和设施", "优先使用清洁能源，采用资源利用率高、污染物排放量少的工艺、设备"⟩
theorem rule_bed5e5192b3f_20 (e : Evidence) (i : Position) :
    review check_bed5e5192b3f_20 e i = .fulfilled ↔
    e.applies check_bed5e5192b3f_20 i (words check_bed5e5192b3f_20 i) = .yes ∧
    e.fact check_bed5e5192b3f_20 i (words check_bed5e5192b3f_20 i) = .yes :=
  positive_iff check_bed5e5192b3f_20 e i
example : tests check_bed5e5192b3f_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十五条（节选）　因经济困难申请代理、刑事辩护法律援助的，应当向法律援助机构提供下列材料：（一）法律援助申请表；（二）居民身份证或者其他有效身份证明，代为申请的还应当提交有代理权的证明；
列举前两项分别核对
-/
def check_35eb53f3edd1_15 : Rule :=
  ⟨"因经济困难申请代理、刑事辩护法律援助的，应当向法律援助机构提供下列材料", .must, "法律援助申请表", "居民身份证或者其他有效身份证明，代为申请的还应当提交有代理权的证明"⟩
theorem rule_35eb53f3edd1_15 (e : Evidence) (i : Position) :
    review check_35eb53f3edd1_15 e i = .fulfilled ↔
    e.applies check_35eb53f3edd1_15 i (words check_35eb53f3edd1_15 i) = .yes ∧
    e.fact check_35eb53f3edd1_15 i (words check_35eb53f3edd1_15 i) = .yes :=
  positive_iff check_35eb53f3edd1_15 e i
example : tests check_35eb53f3edd1_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十二条（节选）　从事城市公共汽车客运或者出租汽车客运经营的驾驶人员，应当符合下列条件：（一）年龄不超过六十周岁，身体健康，无职业禁忌病；（二）取得相应的机动车驾驶证；
列举前两项分别核对
-/
def check_3e211e1dfab8_22 : Rule :=
  ⟨"从事城市公共汽车客运或者出租汽车客运经营的驾驶人员，应当符合下列条件", .must, "年龄不超过六十周岁，身体健康，无职业禁忌病", "取得相应的机动车驾驶证"⟩
theorem rule_3e211e1dfab8_22 (e : Evidence) (i : Position) :
    review check_3e211e1dfab8_22 e i = .fulfilled ↔
    e.applies check_3e211e1dfab8_22 i (words check_3e211e1dfab8_22 i) = .yes ∧
    e.fact check_3e211e1dfab8_22 i (words check_3e211e1dfab8_22 i) = .yes :=
  positive_iff check_3e211e1dfab8_22 e i
example : tests check_3e211e1dfab8_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
