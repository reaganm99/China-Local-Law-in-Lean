import Std

/- 《张家界市城乡建筑风貌管理条例》
张家界市人民代表大会常务委员会 · 索引公布日 2026-10-23，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市城乡建筑风貌管理条例»

/- 原文
第十四条　鼓励在建筑设计中运用土家族、白族、苗族等本土民族传统建筑元素：
（一）土家族传统建筑元素为坡屋顶、小青瓦、穿斗枋、转角楼、七字挑、十字挑、木栏扶手、浅灰墙、花格窗、吊柱等；
（二）白族传统建筑元素为坡屋顶、小青瓦、白粉墙、山花、门楼、照壁、彩绘等；
（三）苗族传统建筑元素为坡屋顶、小青瓦、穿斗枋、檐柱、美人靠、花格窗、廊道等；
（四）其他本土民族传统建筑装饰色彩、民族传统建筑元素。
-/

/- 建筑设计中受到鼓励的本土传统建筑元素。分别识别三类明列元素，并以独立条件接纳经确认属于其他本土民族传统的装饰色彩或建筑元素。 -/
inductive LocalTradition
  | tujia | bai | miao

def listedDesignElements : LocalTradition → List String
  | .tujia => ["坡屋顶", "小青瓦", "穿斗枋", "转角楼", "七字挑", "十字挑",
      "木栏扶手", "浅灰墙", "花格窗", "吊柱"]
  | .bai => ["坡屋顶", "小青瓦", "白粉墙", "山花", "门楼", "照壁", "彩绘"]
  | .miao => ["坡屋顶", "小青瓦", "穿斗枋", "檐柱", "美人靠", "花格窗", "廊道"]

def designElementEncouraged (tradition : LocalTradition) (element : String)
    (otherConfirmedLocalElement : Bool) : Bool :=
  (listedDesignElements tradition).contains element || otherConfirmedLocalElement

theorem sharedRoofElementsEncouraged (tradition : LocalTradition) :
    designElementEncouraged tradition "坡屋顶" false = true ∧
      designElementEncouraged tradition "小青瓦" false = true := by
  cases tradition <;> decide

example : designElementEncouraged .bai "照壁" false = true := by decide
example : designElementEncouraged .miao "照壁" false = false := by decide
example : designElementEncouraged .miao "其他传统装饰色彩" true = true := by decide

end LocalLaw.«湖南省».«张家界市».«张家界市城乡建筑风貌管理条例»


/- 《张家界市城乡建筑风貌管理条例》
张家界市人民代表大会常务委员会 · 索引公布日 2026-10-23，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市城乡建筑风貌管理条例».Extra23

/- 原文
第二十三条　城镇既有居住建筑的窗户、阳台确需设置防盗防护安全设施的，不得超出建筑外墙（外沿）或者栏板（杆）设置，并根据逃生和灭火救援需要预留或者另行设置逃生窗口，鼓励配置辅助疏散逃生设施。
-/

/- 城镇既有居住建筑窗户、阳台确需设置防盗防护安全设施时的适用范围。结合城镇、既有、居住用途、设置位置和确需设置五项条件识别本条适用对象。 -/
inductive Article23Location where
  | window
  | balcony
  | other
  deriving DecidableEq

def article23Applies (urban existing residential necessary : Bool)
    (location : Article23Location) : Bool :=
  urban && existing && residential && necessary &&
    (location == .window || location == .balcony)

theorem article23_applies_to_existing_urban_residential_window :
    article23Applies true true true true .window = true := by decide

example : article23Applies true true true true .balcony = true := by decide
example : article23Applies true true true false .window = false := by decide
example : article23Applies true false true true .balcony = false := by decide
example : article23Applies true true true true .other = false := by decide

end LocalLaw.«湖南省».«张家界市».«张家界市城乡建筑风貌管理条例».Extra23
