import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十五条（节选）　在河道管理范围内，禁止下列行为：（一）建设妨碍行洪的建筑物、构筑物；（二）修建围堤、阻水渠道、阻水道路；
按引导语核对前两项禁止事项
-/
def check_5a1b3fc336a1_25 : Rule :=
  ⟨"在河道管理范围内，禁止下列行为", .ban, "建设妨碍行洪的建筑物、构筑物", "修建围堤、阻水渠道、阻水道路"⟩
theorem rule_5a1b3fc336a1_25 (e : Evidence) (i : Position) :
    review check_5a1b3fc336a1_25 e i = .prohibited ↔
    e.applies check_5a1b3fc336a1_25 i (words check_5a1b3fc336a1_25 i) = .yes ∧
    e.fact check_5a1b3fc336a1_25 i (words check_5a1b3fc336a1_25 i) = .yes :=
  positive_iff check_5a1b3fc336a1_25 e i
example : tests check_5a1b3fc336a1_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十条（节选）　单位和个人应当自觉维护乡村公共环境卫生和村容寨貌整洁，不得有下列行为：（一）乱搭乱建房屋；（二）在禁养区域及其他公共场所放养畜禽；
按引导语核对前两项的归属
-/
def check_1b92b0c33d88_30 : Rule :=
  ⟨"单位和个人应当自觉维护乡村公共环境卫生和村容寨貌整洁，不得有下列行为", .member, "乱搭乱建房屋", "在禁养区域及其他公共场所放养畜禽"⟩
theorem rule_1b92b0c33d88_30 (e : Evidence) (i : Position) :
    review check_1b92b0c33d88_30 e i = .listed ↔
    e.applies check_1b92b0c33d88_30 i (words check_1b92b0c33d88_30 i) = .yes ∧
    e.fact check_1b92b0c33d88_30 i (words check_1b92b0c33d88_30 i) = .yes :=
  positive_iff check_1b92b0c33d88_30 e i
example : tests check_1b92b0c33d88_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十九条（节选）　隆里古城保护范围内，禁止下列行为：（一）随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾，排放生活污水；（二）擅自开山、采石、取土、开矿、开荒、修坟立碑；
按引导语核对前两项禁止事项
-/
def check_7f70057ee054_19 : Rule :=
  ⟨"隆里古城保护范围内，禁止下列行为", .ban, "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾，排放生活污水", "擅自开山、采石、取土、开矿、开荒、修坟立碑"⟩
theorem rule_7f70057ee054_19 (e : Evidence) (i : Position) :
    review check_7f70057ee054_19 e i = .prohibited ↔
    e.applies check_7f70057ee054_19 i (words check_7f70057ee054_19 i) = .yes ∧
    e.fact check_7f70057ee054_19 i (words check_7f70057ee054_19 i) = .yes :=
  positive_iff check_7f70057ee054_19 e i
example : tests check_7f70057ee054_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十条（节选）　隆里古城核心保护区内，除执行本条例第十九条规定外，还禁止下列行为：（一）擅自迁移、拆除、损毁列入保护名录的建（构）筑物；（二）占用、破坏青石板和鹅卵石花街路面；
按引导语核对前两项的归属
-/
def check_7f70057ee054_20 : Rule :=
  ⟨"隆里古城核心保护区内，除执行本条例第十九条规定外，还禁止下列行为", .member, "擅自迁移、拆除、损毁列入保护名录的建（构）筑物", "占用、破坏青石板和鹅卵石花街路面"⟩
theorem rule_7f70057ee054_20 (e : Evidence) (i : Position) :
    review check_7f70057ee054_20 e i = .listed ↔
    e.applies check_7f70057ee054_20 i (words check_7f70057ee054_20 i) = .yes ∧
    e.fact check_7f70057ee054_20 i (words check_7f70057ee054_20 i) = .yes :=
  positive_iff check_7f70057ee054_20 e i
example : tests check_7f70057ee054_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第三十一条（节选）　违反本条例第二十条规定的，按照下列规定处罚：（一）违反第一项规定的，由锦屏县人民政府自然资源主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，锦屏县人民政府自然资源主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任；（二）违反第四项规定的，由锦屏县公安机关依法予以处罚；
按引导语核对前两项的归属
-/
def check_7f70057ee054_31 : Rule :=
  ⟨"违反本条例第二十条规定的，按照下列规定处罚", .member, "违反第一项规定的，由锦屏县人民政府自然资源主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，锦屏县人民政府自然资源主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任", "违反第四项规定的，由锦屏县公安机关依法予以处罚"⟩
theorem rule_7f70057ee054_31 (e : Evidence) (i : Position) :
    review check_7f70057ee054_31 e i = .listed ↔
    e.applies check_7f70057ee054_31 i (words check_7f70057ee054_31 i) = .yes ∧
    e.fact check_7f70057ee054_31 i (words check_7f70057ee054_31 i) = .yes :=
  positive_iff check_7f70057ee054_31 e i
example : tests check_7f70057ee054_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
